import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/errors/worker_error_text.dart';
import '../../../core/files/file_choice.dart';
import '../../../core/format/format_x.dart';
import '../../../core/l10n_x.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/router/app_router.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/validation/western_digits.dart';
import '../../../l10n/app_localizations.dart';
import '../../../shared/widgets/app_text_field.dart';
import '../../../shared/widgets/wk_widgets.dart';
import '../application/worker_providers.dart';
import '../data/worker_repository.dart';
import '../domain/worker_models.dart';
import 'onboarding_scaffold.dart';

const maxYearsOption = 50;

/// «12 سنة» بالتصريف العربي الصح (سنة، سنتان، 3 سنوات، 12 سنة).
String yearsLabel(AppLocalizations l10n, int years) {
  if (years <= 0) return l10n.onbYearsZero;
  if (years == 1) return l10n.onbYearsOne;
  if (years == 2) return l10n.onbYearsTwo;
  if (years <= 10) return l10n.onbYearsFew(years);
  return l10n.onbYearsMany(years);
}

/// الخطوة 1: الاسم والنبذة والخبرة والهاتف والسعر والصورة الشخصية.
class StepBasicInfo extends ConsumerStatefulWidget {
  const StepBasicInfo({super.key, required this.profile});

  final WorkerProfile profile;

  @override
  ConsumerState<StepBasicInfo> createState() => _StepBasicInfoState();
}

class _StepBasicInfoState extends ConsumerState<StepBasicInfo> {
  late final TextEditingController _name;
  late final TextEditingController _bio;
  late final TextEditingController _phone;
  late final TextEditingController _price;
  late int _years;

  Uint8List? _photoBytes;
  bool _photoBusy = false;
  String? _photoError;

  Map<String, String> _errors = {};
  bool _saving = false;
  ApiException? _apiError;

  WorkerRepository get _repo => ref.read(workerRepositoryProvider);

  @override
  void initState() {
    super.initState();
    final p = widget.profile;
    _name = TextEditingController(text: p.displayName);
    _bio = TextEditingController(text: p.bio ?? '');
    _phone = TextEditingController(text: localPhone(p.phone));
    _price = TextEditingController(text: p.priceFrom > 0 ? '${p.priceFrom}' : '');
    _years = p.yearsExperience > maxYearsOption ? maxYearsOption : p.yearsExperience;

    _clearErrorOnTyping(_name, 'name');
    _clearErrorOnTyping(_phone, 'phone');
    _clearErrorOnTyping(_price, 'price');

    if (p.hasPhoto) _loadPhoto();
  }

  /// أول ما المستخدم يكتب في حقل عليه خطأ، الخطأ يختفي (من غير ما يستنى الضغط على «التالي» تاني).
  void _clearErrorOnTyping(TextEditingController controller, String key) {
    var last = controller.text;
    controller.addListener(() {
      if (controller.text == last) return; // تغيير مؤشر أو تركيز، مش كتابة
      last = controller.text;
      if (_errors.containsKey(key)) {
        setState(() => _errors = {..._errors}..remove(key));
      }
    });
  }

  @override
  void dispose() {
    _name.dispose();
    _bio.dispose();
    _phone.dispose();
    _price.dispose();
    super.dispose();
  }

  Future<void> _loadPhoto() async {
    try {
      final bytes = await _repo.getPhotoBytes();
      if (mounted) setState(() => _photoBytes = bytes);
    } on ApiException {
      // الصورة ما اتحمّلتش: نسيب الدايرة بالأيقونة وخلاص.
    }
  }

  Future<void> _pickPhoto() async {
    final l10n = context.l10n;
    final picked = await pickFileSafely(imagesOnly: true);
    if (picked == null || !mounted) return;

    if (!isAllowedExtension(picked.name, imagesOnly: true)) {
      setState(() => _photoError = l10n.wkErrFileType);
      return;
    }
    if (picked.size > maxUploadBytes) {
      setState(() => _photoError = l10n.wkErrFileTooLarge);
      return;
    }

    setState(() {
      _photoBusy = true;
      _photoError = null;
    });
    try {
      await _repo.uploadPhoto(picked.name, picked.bytes);
      ref.read(workerProfileProvider.notifier).markHasPhoto();
      if (!mounted) return;
      setState(() {
        _photoBytes = picked.bytes;
        _photoBusy = false;
      });
    } on ApiException catch (e) {
      if (!mounted) return;
      setState(() {
        _photoBusy = false;
        _photoError = workerErrorText(l10n, e);
      });
    }
  }

  /// الأرقام الغربية دايمًا حتى لو اتكتبت بلوحة عربية.
  String _digits(TextEditingController c) => toWesternDigits(c.text.trim());

  bool _validate(AppLocalizations l10n) {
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

    setState(() {
      _errors = errors;
      _apiError = null;
    });
    return errors.isEmpty;
  }

  Future<void> _next() async {
    final l10n = context.l10n;
    if (!_validate(l10n)) return;

    setState(() => _saving = true);
    try {
      final bio = _bio.text.trim();
      final saved = await _repo.updateProfile(
        displayName: _name.text.trim(),
        bio: bio.isEmpty ? null : bio,
        yearsExperience: _years,
        priceFrom: int.parse(_digits(_price)),
        phone: _digits(_phone),
      );
      ref.read(workerProfileProvider.notifier).setData(saved);
      if (!mounted) return;
      goToOnboardingStep(context, 2);
    } on ApiException catch (e) {
      if (!mounted) return;
      if (e.code == WorkerCodes.profileLocked) {
        context.go(AppRoutes.workerVerification);
        return;
      }
      setState(() {
        _saving = false;
        _apiError = e;
        final server = <String, String>{};
        if (e.fieldErrors.containsKey('displayName')) {
          server['name'] = l10n.onbErrNameRequired;
        }
        if (e.fieldErrors.containsKey('phone')) server['phone'] = l10n.onbErrPhone;
        if (e.fieldErrors.containsKey('priceFrom')) {
          server['price'] = l10n.onbErrPrice;
        }
        _errors = server;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    final hasFieldErrors = _errors.isNotEmpty;

    return OnboardingScaffold(
      step: 1,
      isBusy: _saving,
      onNext: _next,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(l10n.onbStep1Title, style: theme.textTheme.headlineSmall),
          const SizedBox(height: AppSpacing.half),
          Text(
            l10n.onbStep1Subtitle,
            style: theme.textTheme.bodyMedium
                ?.copyWith(color: scheme.onSurfaceVariant),
          ),
          const SizedBox(height: AppSpacing.s3),
          if (hasFieldErrors) ...[
            NoticeBanner(message: l10n.onbErrFixFields),
            const SizedBox(height: AppSpacing.s2),
          ] else if (_apiError != null) ...[
            NoticeBanner(
              message: _apiError!.isOffline
                  ? l10n.wkOffline
                  : workerErrorText(l10n, _apiError!),
              icon: _apiError!.isOffline ? Icons.wifi_off_rounded : null,
              actionLabel: l10n.wkRetry,
              onAction: _next,
            ),
            const SizedBox(height: AppSpacing.s2),
          ],
          _photoPicker(context),
          const SizedBox(height: AppSpacing.s3),
          AppTextField(
            label: l10n.onbNameLabel,
            controller: _name,
            hint: l10n.onbNameHint,
            helper: l10n.onbNameHelper,
            errorText: _errors['name'],
            textInputAction: TextInputAction.next,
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
            onChanged: (value) {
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
            inputFormatters: [
              WesternDigitsFormatter(),
              FilteringTextInputFormatter.digitsOnly,
            ],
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
            inputFormatters: [
              WesternDigitsFormatter(),
              FilteringTextInputFormatter.digitsOnly,
            ],
          ),
        ],
      ),
    );
  }

  Widget _photoPicker(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Column(
      children: [
        Center(
          child: Stack(
            alignment: Alignment.center,
            children: [
              CircleAvatar(
                radius: 48,
                backgroundColor: scheme.surfaceContainerHighest,
                backgroundImage:
                    _photoBytes == null ? null : MemoryImage(_photoBytes!),
                child: _photoBytes == null
                    ? Icon(
                        Icons.person_rounded,
                        size: 48,
                        color: scheme.onSurfaceVariant,
                      )
                    : null,
              ),
              if (_photoBusy) const CircularProgressIndicator(),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.s1),
        Center(
          child: OutlinedButton.icon(
            onPressed: _photoBusy ? null : _pickPhoto,
            icon: const Icon(Icons.add_a_photo_rounded),
            label: Text(l10n.onbAddPhoto),
            style: OutlinedButton.styleFrom(
              minimumSize: const Size(
                AppSpacing.minTouchTarget,
                AppSpacing.minTouchTarget,
              ),
            ),
          ),
        ),
        if (_photoError != null) ...[
          const SizedBox(height: AppSpacing.s1),
          NoticeBanner(message: _photoError!),
        ],
      ],
    );
  }
}