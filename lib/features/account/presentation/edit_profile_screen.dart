import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/errors/booking_error_text.dart';
import '../../../core/format/format_x.dart';
import '../../../core/l10n_x.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/session/auth_models.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/validation/western_digits.dart';
import '../../../shared/widgets/app_text_field.dart';
import '../../../shared/widgets/bottom_action_bar.dart';
import '../../../shared/widgets/picker_widgets.dart';
import '../../../shared/widgets/wk_widgets.dart';
import '../../auth/application/session_provider.dart';
import '../../catalog/data/catalog_repository.dart';
import '../../worker/application/worker_providers.dart';
import '../application/account_providers.dart';
import '../data/account_repository.dart';
import '../domain/account_models.dart';

/// «تعديل البيانات»: الاسم والهاتف والمنطقة. الإيميل للقراءة بس (هو اسم الدخول).
class EditProfileScreen extends ConsumerStatefulWidget {
  const EditProfileScreen({super.key});

  @override
  ConsumerState<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends ConsumerState<EditProfileScreen> {
  static final _phonePattern = RegExp(r'^01[0125]\d{8}$');

  final _name = TextEditingController();
  final _phone = TextEditingController();
  final _email = TextEditingController();

  String? _areaId;
  bool _filled = false;
  bool _saving = false;
  Map<String, String> _errors = {};
  ApiException? _apiError;

  @override
  void dispose() {
    _name.dispose();
    _phone.dispose();
    _email.dispose();
    super.dispose();
  }

  void _fill(AccountProfile profile) {
    _name.text = profile.fullName;
    _phone.text = localPhone(profile.phone);
    _email.text = profile.email;
    _areaId = profile.areaId;
    _filled = true;
  }

  void _clearError(String field) {
    if (_errors.containsKey(field) || _apiError != null) {
      setState(() {
        _errors = {..._errors}..remove(field);
        _apiError = null;
      });
    }
  }

  Map<String, String> _validate() {
    final l10n = context.l10n;
    final errors = <String, String>{};
    if (_name.text.trim().isEmpty) errors['name'] = l10n.acErrName;
    if (!_phonePattern.hasMatch(_phone.text.trim())) {
      errors['phone'] = l10n.acErrPhone;
    }
    return errors;
  }

  Future<void> _pickArea() async {
    final l10n = context.l10n;
    final arabic = Localizations.localeOf(context).languageCode == 'ar';
    final catalog = ref.read(catalogProvider).data;
    if (catalog == null) {
      ref.read(catalogProvider.notifier).reload();
      return;
    }

    final pick = await showOptionSheet<String>(
      context,
      title: l10n.acAreaLabel,
      selected: _areaId,
      options: [
        for (final area in catalog.areas)
          SheetOption<String>(value: area.id, label: area.name(arabic: arabic)),
      ],
    );
    if (pick?.value != null && mounted) {
      setState(() => _areaId = pick!.value);
    }
  }

  Future<void> _save() async {
    final l10n = context.l10n;
    final errors = _validate();
    if (errors.isNotEmpty) {
      setState(() {
        _errors = errors;
        _apiError = null;
      });
      return;
    }

    setState(() {
      _saving = true;
      _errors = {};
      _apiError = null;
    });

    try {
      final saved = await ref.read(accountRepositoryProvider).updateProfile(
            fullName: _name.text.trim(),
            phone: _phone.text.trim(),
            areaId: _areaId,
          );
      ref.read(accountProfileProvider.notifier).setData(saved);

      // اسم الصنايعي العام بيتبع اسم الحساب لو ما اتغيّرش، فنحدّث ملفه كمان.
      if (ref.read(currentUserProvider)?.role == UserRole.worker) {
        ref.invalidate(workerProfileProvider);
      }

      if (!mounted) return;
      setState(() {
        _saving = false;
        _name.text = saved.fullName;
        _phone.text = localPhone(saved.phone);
      });
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(SnackBar(content: Text(l10n.acSaved)));
    } on ApiException catch (e) {
      if (!mounted) return;
      final fields = <String, String>{};
      if (e.fieldErrors.containsKey('fullName')) fields['name'] = l10n.acErrName;
      if (e.fieldErrors.containsKey('phone')) fields['phone'] = l10n.acErrPhone;
      if (e.fieldErrors.containsKey('areaId')) fields['area'] = l10n.acErrArea;

      setState(() {
        _saving = false;
        _errors = fields;
        _apiError = fields.isEmpty ? e : null;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final load = ref.watch(accountProfileProvider);
    final profile = load.data;

    if (profile == null) {
      return Scaffold(
        appBar: AppBar(title: Text(l10n.acEditTitle)),
        body: load.error == null
            ? const LoadingView()
            : LoadErrorView(
                error: load.error!,
                onRetry: () => ref.read(accountProfileProvider.notifier).reload(),
              ),
      );
    }

    if (!_filled) _fill(profile);

    final arabic = Localizations.localeOf(context).languageCode == 'ar';
    final isWorker = ref.watch(currentUserProvider)?.role == UserRole.worker;
    final catalog = ref.watch(catalogProvider).data;
    final areaName =
        _areaId == null ? null : catalog?.areaById(_areaId!)?.name(arabic: arabic);

    final apiError = _apiError;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.acEditTitle)),
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.formPadding),
        children: [
          if (_errors.isNotEmpty) ...[
            NoticeBanner(message: l10n.acFixFields),
            const SizedBox(height: AppSpacing.s2),
          ],
          if (apiError != null) ...[
            NoticeBanner(
              message: apiError.isOffline
                  ? l10n.wkOffline
                  : bookingErrorText(l10n, apiError),
              icon: apiError.isOffline ? Icons.wifi_off_rounded : null,
            ),
            const SizedBox(height: AppSpacing.s2),
          ],
          AppTextField(
            label: l10n.acNameLabel,
            controller: _name,
            errorText: _errors['name'],
            textInputAction: TextInputAction.next,
            maxLength: 100,
            enabled: !_saving,
            onChanged: (_) => _clearError('name'),
          ),
          const SizedBox(height: AppSpacing.s2),
          AppTextField(
            label: l10n.acPhoneLabel,
            controller: _phone,
            helper: isWorker ? l10n.acPhoneHelperWorker : l10n.acPhoneHelperCustomer,
            errorText: _errors['phone'],
            keyboardType: TextInputType.phone,
            textInputAction: TextInputAction.done,
            ltr: true,
            maxLength: 11,
            enabled: !_saving,
            inputFormatters: [
              WesternDigitsFormatter(),
              FilteringTextInputFormatter.digitsOnly,
            ],
            onChanged: (_) => _clearError('phone'),
          ),
          const SizedBox(height: AppSpacing.s2),
          PickerField(
            label: l10n.acAreaLabel,
            valueText: areaName,
            errorText: _errors['area'],
            enabled: !_saving,
            onTap: _pickArea,
          ),
          const SizedBox(height: AppSpacing.s2),
          AppTextField(
            label: l10n.acEmailLabel,
            controller: _email,
            helper: l10n.acEmailHelper,
            ltr: true,
            enabled: false,
          ),
        ],
      ),
      bottomNavigationBar: BottomActionBar(
        children: [
          BusyButton(
            label: l10n.acSave,
            busyLabel: l10n.acSaving,
            isBusy: _saving,
            onPressed: _save,
          ),
        ],
      ),
    );
  }
}
