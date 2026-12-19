import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/errors/booking_error_text.dart';
import '../../../core/files/file_choice.dart';
import '../../../core/format/cairo_time.dart';
import '../../../core/l10n_x.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/router/app_router.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../l10n/app_localizations.dart';
import '../../../shared/widgets/picker_widgets.dart';
import '../../../shared/widgets/wk_widgets.dart';
import '../../catalog/presentation/category_icon.dart';
import '../../discovery/application/discovery_providers.dart';
import '../../discovery/data/discovery_repository.dart';
import '../../discovery/domain/discovery_models.dart';
import '../application/booking_providers.dart';
import '../data/booking_repository.dart';
import 'booking_photo_picker.dart';

/// طلب خدمة من صنايعي: تخصص (من تخصصاته)، يوم ووقت (بتوقيت القاهرة)، منطقة (من مناطقه)،
/// عنوان، ووصف المشكلة، وصور اختيارية للمشكلة (لحد 3). الموعد «مطلوب» مش مؤكد لحد ما الصنايعي يقبل.
class NewBookingScreen extends ConsumerStatefulWidget {
  const NewBookingScreen({super.key, required this.workerId});

  final String workerId;

  @override
  ConsumerState<NewBookingScreen> createState() => _NewBookingScreenState();
}

class _NewBookingScreenState extends ConsumerState<NewBookingScreen> {
  static const _maxAddress = 300;
  static const _maxDescription = 500;
  static const _maxPhotos = BookingPhotoPicker.maxPhotos;

  // الأوقات المتاحة للاختيار: من 7:00 ص لـ 11:00 م كل نص ساعة.
  static const _firstSlot = 7 * 60;
  static const _lastSlot = 23 * 60;
  static const _slotStep = 30;
  static const _daysAhead = 30;

  final _address = TextEditingController();
  final _description = TextEditingController();

  WorkerPublicProfile? _profile;
  ApiException? _loadError;

  String? _categoryId;
  String? _areaId;

  /// اليوم المختار (00:00 بساعة القاهرة، محفوظ كـ DateTime.utc علشان نتجنب فروق التوقيت).
  DateTime? _day;

  /// الوقت المختار بالدقايق من بداية اليوم.
  int? _minutes;

  /// صور المشكلة المختارة (لسه ما اترفعتش: بتترفع بعد ما الطلب يتسجّل).
  final List<PickedFile> _photos = [];
  String? _photoError;

  bool _submitted = false;
  bool _sending = false;

  /// الطلب اتسجّل والصور بتترفع دلوقتي (بيغيّر نص الزرار).
  bool _uploadingPhotos = false;
  ApiException? _error;
  Map<String, String> _serverErrors = const {};

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    _address.dispose();
    _description.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    setState(() => _loadError = null);
    try {
      final profile =
          await ref.read(discoveryRepositoryProvider).getWorker(widget.workerId);
      if (!mounted) return;

      // لو جاي من بحث بتخصص أو منطقة معيّنة، وهما عند الصنايعي: نختارهم تلقائي.
      final filter = ref.read(workerFilterProvider);
      setState(() {
        _profile = profile;
        _categoryId = _preselect(profile.categories.map((c) => c.id), filter.categoryId);
        _areaId = _preselect(profile.areas.map((a) => a.id), filter.areaId);
      });
    } on ApiException catch (e) {
      if (!mounted) return;
      setState(() => _loadError = e);
    }
  }

  String? _preselect(Iterable<String> ids, String? preferred) {
    final list = ids.toList();
    if (preferred != null && list.contains(preferred)) return preferred;
    return list.length == 1 ? list.first : null;
  }

  void _dropServerError(String field) {
    if (!_serverErrors.containsKey(field)) return;
    _serverErrors = {..._serverErrors}..remove(field);
  }

  // ───────────────────────────────────────────── الاختيارات

  Future<void> _pickCategory(WorkerPublicProfile profile) async {
    final l10n = context.l10n;
    final arabic = Localizations.localeOf(context).languageCode == 'ar';

    final pick = await showOptionSheet<String>(
      context,
      title: l10n.nbFieldCategory,
      selected: _categoryId,
      options: [
        for (final c in profile.categories)
          SheetOption<String>(
            value: c.id,
            label: c.name(arabic: arabic),
            icon: categoryIcon(c.iconName),
          ),
      ],
    );
    if (pick == null || pick.value == null || !mounted) return;
    setState(() {
      _categoryId = pick.value;
      _dropServerError('categoryId');
    });
  }

  Future<void> _pickArea(WorkerPublicProfile profile) async {
    final l10n = context.l10n;
    final arabic = Localizations.localeOf(context).languageCode == 'ar';

    final pick = await showOptionSheet<String>(
      context,
      title: l10n.nbFieldArea,
      selected: _areaId,
      options: [
        for (final a in profile.areas)
          SheetOption<String>(value: a.id, label: a.name(arabic: arabic)),
      ],
    );
    if (pick == null || pick.value == null || !mounted) return;
    setState(() {
      _areaId = pick.value;
      _dropServerError('areaId');
    });
  }

  String _dayLabel(AppLocalizations l10n, DateTime day, int offset, bool arabic) {
    final text = formatWallDay(day, arabic: arabic);
    return switch (offset) {
      0 => '${l10n.nbToday} · $text',
      1 => '${l10n.nbTomorrow} · $text',
      _ => text,
    };
  }

  Future<void> _pickDay() async {
    final l10n = context.l10n;
    final arabic = Localizations.localeOf(context).languageCode == 'ar';
    final today = cairoDayStart(cairoNow());

    final pick = await showOptionSheet<DateTime>(
      context,
      title: l10n.nbFieldDate,
      subtitle: l10n.nbDateHelper,
      selected: _day,
      options: [
        for (var i = 0; i < _daysAhead; i++)
          SheetOption<DateTime>(
            value: today.add(Duration(days: i)),
            label: _dayLabel(l10n, today.add(Duration(days: i)), i, arabic),
          ),
      ],
    );
    if (pick == null || pick.value == null || !mounted) return;

    setState(() {
      _day = pick.value;
      _dropServerError('date');
      // لو الوقت المختار بقى في الماضي بعد تغيير اليوم (اليوم الحالي): نمسحه.
      if (_minutes != null && _momentIsPast(_day!, _minutes!)) _minutes = null;
    });
  }

  /// الأوقات المتاحة في [day]. لو اليوم هو النهارده، بنشيل اللي عدّى.
  List<int> _slots(DateTime day) {
    final now = cairoNow();
    final isToday = isSameWallDay(day, now);
    final nowMinutes = now.hour * 60 + now.minute;

    return [
      for (var m = _firstSlot; m <= _lastSlot; m += _slotStep)
        if (!isToday || m > nowMinutes) m,
    ];
  }

  String _clockLabel(int minutes, bool arabic) => formatClock(
        DateTime.utc(2000, 1, 1, minutes ~/ 60, minutes % 60),
        arabic: arabic,
      );

  Future<void> _pickTime() async {
    final l10n = context.l10n;
    final arabic = Localizations.localeOf(context).languageCode == 'ar';
    final day = _day;

    if (day == null) {
      _snack(l10n.nbPickDateFirst);
      return;
    }
    final slots = _slots(day);
    if (slots.isEmpty) {
      _snack(l10n.nbNoTimesToday);
      return;
    }

    final pick = await showOptionSheet<int>(
      context,
      title: l10n.nbFieldTime,
      subtitle: l10n.nbTimeHelper,
      selected: _minutes,
      options: [
        for (final m in slots)
          SheetOption<int>(value: m, label: _clockLabel(m, arabic)),
      ],
    );
    if (pick == null || pick.value == null || !mounted) return;
    setState(() {
      _minutes = pick.value;
      _dropServerError('time');
    });
  }

  void _snack(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  // ───────────────────────────────────────────── صور المشكلة

  Future<void> _addPhoto() async {
    final l10n = context.l10n;
    if (_sending || _photos.length >= _maxPhotos) return;

    final picked = await pickFileSafely(imagesOnly: true);
    if (picked == null || !mounted) return;

    if (!isAllowedExtension(picked.name, imagesOnly: true)) {
      setState(() => _photoError = l10n.nbPhotoErrType);
      return;
    }
    if (picked.size > maxUploadBytes) {
      setState(() => _photoError = l10n.wkErrFileTooLarge);
      return;
    }

    setState(() {
      _photos.add(picked);
      _photoError = null;
    });
  }

  void _removePhoto(int index) {
    if (_sending || index < 0 || index >= _photos.length) return;
    setState(() {
      _photos.removeAt(index);
      _photoError = null;
    });
  }

  // ───────────────────────────────────────────── التحقق والإرسال

  bool _momentIsPast(DateTime day, int minutes) {
    final wall = DateTime.utc(day.year, day.month, day.day, minutes ~/ 60, minutes % 60);
    return cairoToInstant(wall).isBefore(DateTime.now().toUtc());
  }

  Map<String, String> _validate(AppLocalizations l10n) {
    final errors = <String, String>{};
    final day = _day;
    final minutes = _minutes;

    if (_categoryId == null) errors['categoryId'] = l10n.nbErrCategory;
    if (_areaId == null) errors['areaId'] = l10n.nbErrArea;

    if (day == null) {
      errors['date'] = l10n.nbErrDateRequired;
    } else if (day.isBefore(cairoDayStart(cairoNow()))) {
      errors['date'] = l10n.nbErrDatePast;
    }

    if (minutes == null) {
      errors['time'] = l10n.nbErrTimeRequired;
    } else if (day != null && !errors.containsKey('date') && _momentIsPast(day, minutes)) {
      errors['time'] = l10n.nbErrTimePast;
    }

    if (_address.text.trim().isEmpty) errors['address'] = l10n.nbErrAddress;
    if (_description.text.trim().isEmpty) errors['description'] = l10n.nbErrDescription;
    return errors;
  }

  /// أخطاء السيرفر (لو الفحص المحلي عدّى لكن السيرفر رفض) → رسائل جنب الحقول.
  Map<String, String> _fromServer(ApiException e, AppLocalizations l10n) {
    final mapped = <String, String>{};
    for (final field in e.fieldErrors.keys) {
      switch (field) {
        case 'categoryId':
          mapped['categoryId'] = l10n.nbErrCategory;
        case 'areaId':
          mapped['areaId'] = l10n.nbErrArea;
        case 'address':
          mapped['address'] = l10n.nbErrAddress;
        case 'description':
          mapped['description'] = l10n.nbErrDescription;
        case 'requestedAt':
          mapped['time'] = l10n.nbErrTimePast;
      }
    }
    return mapped;
  }

  Future<void> _submit() async {
    final l10n = context.l10n;
    final profile = _profile;
    if (profile == null || _sending) return;

    setState(() {
      _submitted = true;
      _error = null;
    });
    if (_validate(l10n).isNotEmpty) return;

    final day = _day!;
    final minutes = _minutes!;
    final wall = DateTime.utc(day.year, day.month, day.day, minutes ~/ 60, minutes % 60);

    setState(() => _sending = true);
    try {
      final repo = ref.read(bookingRepositoryProvider);
      final created = await repo.create(
        workerId: profile.id,
        categoryId: _categoryId!,
        areaId: _areaId!,
        address: _address.text.trim(),
        description: _description.text.trim(),
        requestedAt: cairoToInstant(wall),
      );

      // الطلب اتسجّل. الصور بتتبعت بعده واحدة واحدة، وفشل صورة ما بيلغيش الطلب
      // (الشاشة اللي بعدها بتقول للعميل إن في صور ما اترفعتش).
      var failedPhotos = 0;
      if (_photos.isNotEmpty) {
        if (mounted) setState(() => _uploadingPhotos = true);
        for (final photo in List<PickedFile>.of(_photos)) {
          try {
            await repo.uploadPhoto(
              bookingId: created.id,
              name: photo.name,
              bytes: photo.bytes,
            );
          } on ApiException {
            failedPhotos++;
          }
        }
      }

      if (!mounted) return;
      refreshBookingData(ref);
      context.pushReplacement(
        failedPhotos > 0
            ? AppRoutes.bookingSentWith(photosFailed: failedPhotos)
            : AppRoutes.bookingSent,
      );
    } on ApiException catch (e) {
      if (!mounted) return;
      final fields = _fromServer(e, l10n);
      setState(() {
        _sending = false;
        _uploadingPhotos = false;
        _serverErrors = fields;
        // لو مفيش حقل نشاور عليه: رسالة عامة فوق.
        _error = fields.isEmpty ? e : null;
      });
    }
  }

  // ───────────────────────────────────────────── العرض

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final profile = _profile;
    final loadError = _loadError;

    final Widget body;
    if (profile != null) {
      body = _form(context, profile);
    } else if (loadError != null) {
      body = loadError.statusCode == 404
          ? EmptyState(icon: Icons.person_off_outlined, title: l10n.beWorkerNotAvailable)
          : LoadErrorView(error: loadError, onRetry: _load);
    } else {
      body = const LoadingView();
    }

    return Scaffold(
      appBar: AppBar(title: Text(l10n.nbTitle)),
      body: body,
      bottomNavigationBar: profile == null ? null : _submitBar(context),
    );
  }

  Widget _submitBar(BuildContext context) {
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: scheme.surface,
        border: Border(top: BorderSide(color: scheme.outlineVariant)),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.formPadding),
          child: BusyButton(
            label: l10n.nbSend,
            busyLabel: _uploadingPhotos ? l10n.nbSendingPhotos : l10n.nbSending,
            isBusy: _sending,
            onPressed: _submit,
          ),
        ),
      ),
    );
  }

  Widget _form(BuildContext context, WorkerPublicProfile profile) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final arabic = Localizations.localeOf(context).languageCode == 'ar';

    final local = _submitted ? _validate(l10n) : const <String, String>{};
    String? errorOf(String field) => local[field] ?? _serverErrors[field];

    String? categoryName;
    for (final c in profile.categories) {
      if (c.id == _categoryId) categoryName = c.name(arabic: arabic);
    }
    String? areaName;
    for (final a in profile.areas) {
      if (a.id == _areaId) areaName = a.name(arabic: arabic);
    }

    final day = _day;
    final minutes = _minutes;

    final dayText = day == null ? null : _dayLabel(l10n, day, _offsetOf(day), arabic);
    final timeText = minutes == null ? null : _clockLabel(minutes, arabic);
    final momentText = (day != null && minutes != null)
        ? '${formatWallDay(day, arabic: arabic)} · ${_clockLabel(minutes, arabic)}'
        : '-';

    return ListView(
      padding: const EdgeInsets.all(AppSpacing.formPadding),
      children: [
        NoticeBanner(message: l10n.nbInfo, kind: NoticeKind.info),
        if (_error != null) ...[
          const SizedBox(height: AppSpacing.s2),
          NoticeBanner(message: bookingErrorText(l10n, _error!)),
        ],
        const SizedBox(height: AppSpacing.s3),
        PickerField(
          label: l10n.nbFieldCategory,
          valueText: categoryName,
          errorText: errorOf('categoryId'),
          enabled: !_sending,
          onTap: () => _pickCategory(profile),
        ),
        const SizedBox(height: AppSpacing.s2),
        PickerField(
          label: l10n.nbFieldDate,
          valueText: dayText,
          helperText: l10n.nbDateHelper,
          errorText: errorOf('date'),
          icon: Icons.event_outlined,
          enabled: !_sending,
          onTap: _pickDay,
        ),
        const SizedBox(height: AppSpacing.s2),
        PickerField(
          label: l10n.nbFieldTime,
          valueText: timeText,
          helperText: l10n.nbTimeHelper,
          errorText: errorOf('time'),
          icon: Icons.schedule_rounded,
          enabled: !_sending,
          onTap: _pickTime,
        ),
        const SizedBox(height: AppSpacing.s2),
        PickerField(
          label: l10n.nbFieldArea,
          valueText: areaName,
          errorText: errorOf('areaId'),
          enabled: !_sending,
          onTap: () => _pickArea(profile),
        ),
        const SizedBox(height: AppSpacing.s2),
        TextField(
          controller: _address,
          enabled: !_sending,
          maxLength: _maxAddress,
          minLines: 2,
          maxLines: 3,
          keyboardType: TextInputType.streetAddress,
          textInputAction: TextInputAction.next,
          onChanged: (_) => setState(() => _dropServerError('address')),
          decoration: InputDecoration(
            labelText: l10n.nbFieldAddress,
            helperText: l10n.nbAddressHelper,
            errorText: errorOf('address'),
            alignLabelWithHint: true,
          ),
        ),
        const SizedBox(height: AppSpacing.s2),
        CounterTextField(
          label: l10n.nbFieldDescription,
          hint: l10n.nbDescriptionHint,
          helper: l10n.nbDescriptionHelper,
          controller: _description,
          maxLength: _maxDescription,
          minLines: 4,
          enabled: !_sending,
          errorText: errorOf('description'),
          onChanged: (_) => setState(() => _dropServerError('description')),
        ),
        const SizedBox(height: AppSpacing.s2),
        BookingPhotoPicker(
          photos: _photos,
          enabled: !_sending,
          errorText: _photoError,
          onAdd: _addPhoto,
          onRemove: _removePhoto,
        ),
        const SizedBox(height: AppSpacing.s3),
        OutlinedCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(l10n.nbSummaryTitle, style: theme.textTheme.titleMedium),
              const SizedBox(height: AppSpacing.s1),
              InfoRow(label: l10n.bkRowWorker, value: profile.displayName),
              InfoRow(label: l10n.nbFieldCategory, value: categoryName ?? '-'),
              InfoRow(label: l10n.bkDatePending, value: momentText),
              InfoRow(label: l10n.bkRowPrice, value: l10n.custPriceFrom(profile.priceFrom)),
              const SizedBox(height: AppSpacing.half),
              Text(
                l10n.custPriceNote,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                  height: 1.5,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.s2),
      ],
    );
  }

  /// كام يوم بعد النهارده (0 = النهارده)، علشان «اليوم» و«غدًا» يظهروا في الحقل.
  int _offsetOf(DateTime day) =>
      day.difference(cairoDayStart(cairoNow())).inDays;
}
