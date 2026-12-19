import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/errors/worker_error_text.dart';
import '../../../core/format/format_x.dart';
import '../../../core/l10n_x.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/router/app_router.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/validation/western_digits.dart';
import '../../../l10n/app_localizations.dart';
import '../../../shared/widgets/app_text_field.dart';
import '../../../shared/widgets/bottom_action_bar.dart';
import '../../../shared/widgets/wk_widgets.dart';
import '../../catalog/data/catalog_repository.dart';
import '../../catalog/domain/catalog_models.dart';
import '../../catalog/presentation/category_icon.dart';
import '../application/worker_providers.dart';
import '../data/worker_repository.dart';
import '../domain/worker_models.dart';
import 'step_areas.dart' show areasCounterText;
import 'step_basic_info.dart' show maxYearsOption, yearsLabel;

/// «تعديل ملف العمل» للصنايعي الموثّق: الاسم والنبذة والخبرة والهاتف والسعر والتخصصات والمناطق
/// في شاشة واحدة (بدل خطوات التسجيل الخمس). الصورة والوثائق مش هنا.
/// السيرفر بيقفل التعديل بس وقت المراجعة (profile_locked)، والتعديل مابيغيّرش حالة التوثيق.
class EditWorkerProfileScreen extends ConsumerWidget {
  const EditWorkerProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final load = ref.watch(workerProfileProvider);
    final profile = load.data;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.wpEditTitle),
        leading: BackButton(
          onPressed: () => context.canPop()
              ? context.pop()
              : context.go(AppRoutes.workerAccount),
        ),
      ),
      body: profile != null
          ? _EditForm(profile: profile)
          : load.error != null
              ? LoadErrorView(
                  error: load.error!,
                  onRetry: () => ref.read(workerProfileProvider.notifier).reload(),
                )
              : const LoadingView(),
    );
  }
}

class _EditForm extends ConsumerStatefulWidget {
  const _EditForm({required this.profile});

  final WorkerProfile profile;

  @override
  ConsumerState<_EditForm> createState() => _EditFormState();
}

class _EditFormState extends ConsumerState<_EditForm> {
  late final TextEditingController _name;
  late final TextEditingController _bio;
  late final TextEditingController _phone;
  late final TextEditingController _price;
  late int _years;
  late String? _categoryId;
  late final Set<String> _areas;

  Map<String, String> _errors = {};
  bool _saving = false;
  ApiException? _apiError;

  @override
  void initState() {
    super.initState();
    final p = widget.profile;
    _name = TextEditingController(text: p.displayName);
    _bio = TextEditingController(text: p.bio ?? '');
    _phone = TextEditingController(text: localPhone(p.phone));
    _price = TextEditingController(text: p.priceFrom > 0 ? '${p.priceFrom}' : '');
    _years = p.yearsExperience > maxYearsOption ? maxYearsOption : p.yearsExperience;
    // تخصص واحد. لو في أكتر من واحد محفوظ من بيانات قديمة بنبدأ بأول واحد والحفظ بيخلّيه واحد.
    _categoryId = p.categoryIds.isEmpty ? null : p.categoryIds.first;
    _areas = p.areaIds.toSet();
  }

  @override
  void dispose() {
    _name.dispose();
    _bio.dispose();
    _phone.dispose();
    _price.dispose();
    super.dispose();
  }

  /// أول ما المستخدم يكتب في حقل عليه خطأ، الخطأ يختفي.
  void _clear(String key) {
    if (_errors.containsKey(key) || _apiError != null) {
      setState(() {
        _errors = {..._errors}..remove(key);
        _apiError = null;
      });
    }
  }

  /// الأرقام الغربية دايمًا حتى لو اتكتبت بلوحة عربية.
  String _digits(TextEditingController c) => toWesternDigits(c.text.trim());

  bool _validate(AppLocalizations l10n, Catalog catalog) {
    final errors = <String, String>{};

    final name = _name.text.trim();
    if (name.isEmpty) {
      errors['name'] = l10n.onbErrNameRequired;
    } else if (name.length > 100) {
      errors['name'] = l10n.onbErrNameLong;
    }

    if (!RegExp(r'^01\d{9}$').hasMatch(_digits(_phone))) {
      errors['phone'] = l10n.onbErrPhone;
    }

    final price = int.tryParse(_digits(_price)) ?? 0;
    if (price <= 0) {
      errors['price'] = l10n.onbErrPrice;
    } else if (price > 100000) {
      errors['price'] = l10n.onbErrPriceMax;
    }

    final categoryId = _categoryId;
    if (categoryId == null || catalog.categoryById(categoryId) == null) {
      errors['categories'] = l10n.onbCategoriesError;
    }
    if (_areas.where((id) => catalog.areaById(id) != null).isEmpty) {
      errors['areas'] = l10n.onbAreasError;
    }

    setState(() {
      _errors = errors;
      _apiError = null;
    });
    return errors.isEmpty;
  }

  Future<void> _save(Catalog catalog) async {
    final l10n = context.l10n;
    FocusScope.of(context).unfocus();
    if (!_validate(l10n, catalog)) return;

    setState(() => _saving = true);

    try {
      final repo = ref.read(workerRepositoryProvider);
      final bio = _bio.text.trim();

      // التخصص والمناطق الفعّالة بس (ممكن تخصص اتعطّل بعد ما اتختار).
      final categoryId = _categoryId!;
      final areaIds = _areas.where((id) => catalog.areaById(id) != null).toList();

      // التلات مكالمات بالترتيب. لو واحدة فشلت، اللي قبلها اتحفظ والضغط على «حفظ» تاني آمن.
      await repo.updateProfile(
        displayName: _name.text.trim(),
        bio: bio.isEmpty ? null : bio,
        yearsExperience: _years,
        priceFrom: int.parse(_digits(_price)),
        phone: _digits(_phone),
      );
      await repo.setCategories([categoryId]);
      final saved = await repo.setAreas(areaIds);

      ref.read(workerProfileProvider.notifier).setData(saved);
      ref.read(workerDashboardProvider.notifier).reload();

      if (!mounted) return;
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(SnackBar(content: Text(l10n.wpSaved)));
      if (context.canPop()) {
        context.pop();
      } else {
        context.go(AppRoutes.workerAccount);
      }
    } on ApiException catch (e) {
      if (!mounted) return;
      final server = <String, String>{};
      if (e.fieldErrors.containsKey('displayName')) {
        server['name'] = l10n.onbErrNameRequired;
      }
      if (e.fieldErrors.containsKey('phone')) server['phone'] = l10n.onbErrPhone;
      if (e.fieldErrors.containsKey('priceFrom')) server['price'] = l10n.onbErrPrice;

      setState(() {
        _saving = false;
        _errors = server;
        _apiError = server.isEmpty ? e : null;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final arabic = Localizations.localeOf(context).languageCode == 'ar';

    final catalogLoad = ref.watch(catalogProvider);
    final catalog = catalogLoad.data;
    final apiError = _apiError;

    return Column(
      children: [
        Expanded(
          child: ListView(
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            padding: const EdgeInsets.all(AppSpacing.formPadding),
            children: [
              Text(
                l10n.wpEditSubtitle,
                style: theme.textTheme.bodyMedium
                    ?.copyWith(color: scheme.onSurfaceVariant),
              ),
              const SizedBox(height: AppSpacing.s2),
              if (_errors.isNotEmpty) ...[
                NoticeBanner(message: l10n.onbErrFixFields),
                const SizedBox(height: AppSpacing.s2),
              ] else if (apiError != null) ...[
                NoticeBanner(
                  message: apiError.isOffline
                      ? l10n.wkOffline
                      : workerErrorText(l10n, apiError),
                  icon: apiError.isOffline ? Icons.wifi_off_rounded : null,
                ),
                const SizedBox(height: AppSpacing.s2),
              ],
              AppTextField(
                label: l10n.onbNameLabel,
                controller: _name,
                hint: l10n.onbNameHint,
                helper: l10n.onbNameHelper,
                errorText: _errors['name'],
                textInputAction: TextInputAction.next,
                enabled: !_saving,
                onChanged: (_) => _clear('name'),
              ),
              const SizedBox(height: AppSpacing.s2),
              CounterTextField(
                label: l10n.onbBioLabel,
                controller: _bio,
                maxLength: 300,
                hint: l10n.onbBioHint,
                helper: l10n.onbBioHelper,
                minLines: 3,
              ),
              const SizedBox(height: AppSpacing.s2),
              DropdownButtonFormField<int>(
                initialValue: _years,
                decoration: InputDecoration(
                  labelText: l10n.onbYearsLabel,
                  helperText: l10n.onbYearsHelper,
                ),
                items: [
                  for (var y = 0; y <= maxYearsOption; y++)
                    DropdownMenuItem<int>(
                      value: y,
                      child: Text(yearsLabel(l10n, y)),
                    ),
                ],
                onChanged: _saving
                    ? null
                    : (value) {
                        if (value != null) setState(() => _years = value);
                      },
              ),
              const SizedBox(height: AppSpacing.s2),
              AppTextField(
                label: l10n.onbPhoneLabel,
                controller: _phone,
                helper: l10n.onbPhoneHelper,
                errorText: _errors['phone'],
                keyboardType: TextInputType.phone,
                textInputAction: TextInputAction.next,
                ltr: true,
                maxLength: 11,
                enabled: !_saving,
                inputFormatters: [
                  WesternDigitsFormatter(),
                  FilteringTextInputFormatter.digitsOnly,
                ],
                onChanged: (_) => _clear('phone'),
              ),
              const SizedBox(height: AppSpacing.s2),
              AppTextField(
                label: l10n.onbPriceLabel,
                controller: _price,
                helper: l10n.onbPriceHelper,
                errorText: _errors['price'],
                keyboardType: TextInputType.number,
                textInputAction: TextInputAction.done,
                ltr: true,
                maxLength: 6,
                enabled: !_saving,
                inputFormatters: [
                  WesternDigitsFormatter(),
                  FilteringTextInputFormatter.digitsOnly,
                ],
                onChanged: (_) => _clear('price'),
              ),
              const SizedBox(height: AppSpacing.s3),
              Text(l10n.onbStep2Title, style: theme.textTheme.titleMedium),
              const SizedBox(height: AppSpacing.s1),
              if (_errors['categories'] != null) ...[
                NoticeBanner(message: _errors['categories']!),
                const SizedBox(height: AppSpacing.s1),
              ],
              if (catalog == null)
                SizedBox(
                  height: 120,
                  child: catalogLoad.error != null
                      ? LoadErrorView(
                          error: catalogLoad.error!,
                          onRetry: () =>
                              ref.read(catalogProvider.notifier).reload(),
                        )
                      : const LoadingView(),
                )
              else ...[
                Wrap(
                  spacing: AppSpacing.s1,
                  runSpacing: AppSpacing.s1,
                  children: [
                    for (final category in catalog.categories)
                      ChoiceChip(
                        avatar: Icon(categoryIcon(category.iconName), size: 18),
                        label: Text(category.name(arabic: arabic)),
                        selected: _categoryId == category.id,
                        // اختيار واحد: الضغط على المختار مش بيشيله.
                        onSelected: _saving
                            ? null
                            : (value) {
                                if (!value) return;
                                setState(() {
                                  _categoryId = category.id;
                                  _errors = {..._errors}..remove('categories');
                                });
                              },
                      ),
                  ],
                ),
                const SizedBox(height: AppSpacing.s3),
                Text(l10n.onbStep3Title, style: theme.textTheme.titleMedium),
                const SizedBox(height: AppSpacing.s1),
                if (_errors['areas'] != null) ...[
                  NoticeBanner(message: _errors['areas']!),
                  const SizedBox(height: AppSpacing.s1),
                ],
                Wrap(
                  spacing: AppSpacing.s1,
                  runSpacing: AppSpacing.s1,
                  children: [
                    for (final area in catalog.areas)
                      FilterChip(
                        label: Text(area.name(arabic: arabic)),
                        selected: _areas.contains(area.id),
                        onSelected: _saving
                            ? null
                            : (value) => setState(() {
                                  if (value) {
                                    _areas.add(area.id);
                                  } else {
                                    _areas.remove(area.id);
                                  }
                                  _errors = {..._errors}..remove('areas');
                                }),
                      ),
                  ],
                ),
                const SizedBox(height: AppSpacing.s1),
                Text(
                  areasCounterText(
                    l10n,
                    _areas.where((id) => catalog.areaById(id) != null).length,
                  ),
                  style: theme.textTheme.bodySmall
                      ?.copyWith(color: scheme.onSurfaceVariant),
                ),
              ],
            ],
          ),
        ),
        BottomActionBar(
          children: [
            BusyButton(
              label: l10n.acSave,
              busyLabel: l10n.acSaving,
              isBusy: _saving,
              onPressed: catalog == null ? null : () => _save(catalog),
            ),
          ],
        ),
      ],
    );
  }
}
