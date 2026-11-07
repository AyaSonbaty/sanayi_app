import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/errors/booking_error_text.dart';
import '../../../core/l10n_x.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../shared/widgets/wk_widgets.dart';
import '../../catalog/presentation/category_icon.dart';
import '../data/admin_category_repository.dart';
import '../domain/admin_category_models.dart';

/// ورقة «إضافة تصنيف» (category = null) أو «تعديل التصنيف». بترجّع التصنيف المحفوظ.
Future<AdminCategory?> showCategorySheet(
  BuildContext context, {
  AdminCategory? category,
}) {
  return showModalBottomSheet<AdminCategory>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (_) => CategorySheet(category: category),
  );
}

class CategorySheet extends ConsumerStatefulWidget {
  const CategorySheet({super.key, this.category});

  final AdminCategory? category;

  @override
  ConsumerState<CategorySheet> createState() => _CategorySheetState();
}

class _CategorySheetState extends ConsumerState<CategorySheet> {
  static const _maxName = 30;

  late final TextEditingController _name =
      TextEditingController(text: widget.category?.nameAr ?? '');
  late String? _icon = widget.category?.iconName;

  String? _nameError;
  String? _iconError;
  ApiException? _apiError;
  bool _saving = false;

  bool get _isEdit => widget.category != null;
  bool get _iconLocked => widget.category?.isBase ?? false;

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final l10n = context.l10n;
    final name = _name.text.trim().replaceAll(RegExp(r'\s+'), ' ');

    final nameError = name.isEmpty ? l10n.adCatErrName : null;
    final iconError = (!_iconLocked && _icon == null) ? l10n.adCatErrIcon : null;
    if (nameError != null || iconError != null) {
      setState(() {
        _nameError = nameError;
        _iconError = iconError;
        _apiError = null;
      });
      return;
    }

    setState(() {
      _saving = true;
      _nameError = null;
      _iconError = null;
      _apiError = null;
    });

    try {
      final repo = ref.read(adminCategoryRepositoryProvider);
      final existing = widget.category;
      final saved = existing == null
          ? await repo.create(nameAr: name, iconName: _icon!)
          : await repo.update(
              existing.id,
              nameAr: name,
              iconName: _icon ?? existing.iconName,
            );
      if (!mounted) return;
      Navigator.of(context).pop(saved);
    } on ApiException catch (e) {
      if (!mounted) return;

      String? nameMessage;
      String? iconMessage;
      final nameCodes = e.fieldErrors['nameAr'] ?? const <String>[];
      if (nameCodes.contains('taken')) {
        nameMessage = l10n.adCatErrTaken;
      } else if (nameCodes.contains('too_long')) {
        nameMessage = l10n.adCatErrNameLong;
      } else if (nameCodes.isNotEmpty) {
        nameMessage = l10n.adCatErrName;
      }
      if (e.fieldErrors.containsKey('iconName')) iconMessage = l10n.adCatErrIcon;

      setState(() {
        _saving = false;
        _nameError = nameMessage;
        _iconError = iconMessage;
        _apiError = (nameMessage == null && iconMessage == null) ? e : null;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final apiError = _apiError;

    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(
        AppSpacing.formPadding,
        0,
        AppSpacing.formPadding,
        AppSpacing.formPadding + MediaQuery.viewInsetsOf(context).bottom,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            _isEdit ? l10n.adCatSheetEditTitle : l10n.adCatSheetAddTitle,
            style: theme.textTheme.titleLarge,
          ),
          const SizedBox(height: AppSpacing.s2),
          if (apiError != null) ...[
            NoticeBanner(
              message: apiError.isOffline
                  ? l10n.wkOffline
                  : bookingErrorText(l10n, apiError),
              icon: apiError.isOffline ? Icons.wifi_off_rounded : null,
            ),
            const SizedBox(height: AppSpacing.s2),
          ],
          TextField(
            controller: _name,
            enabled: !_saving,
            maxLength: _maxName,
            textInputAction: TextInputAction.done,
            onChanged: (_) {
              if (_nameError != null) setState(() => _nameError = null);
            },
            onSubmitted: (_) => _save(),
            buildCounter: (
              context, {
              required currentLength,
              required isFocused,
              required maxLength,
            }) =>
                Text('$currentLength / $maxLength'),
            decoration: InputDecoration(
              labelText: l10n.adCatNameLabel,
              hintText: l10n.adCatNameHint,
              helperText: _isEdit ? null : l10n.adCatNameHelper,
              errorText: _nameError,
            ),
          ),
          const SizedBox(height: AppSpacing.s2),
          Text(l10n.adCatIconLabel, style: theme.textTheme.titleMedium),
          const SizedBox(height: AppSpacing.s1),
          if (_iconLocked)
            _lockedIcon(context)
          else
            _iconGrid(context),
          if (_iconError != null)
            Padding(
              padding: const EdgeInsets.only(top: AppSpacing.s1),
              child: Row(
                children: [
                  Icon(Icons.error_outline_rounded, size: 18, color: scheme.error),
                  const SizedBox(width: AppSpacing.half + 2),
                  Expanded(
                    child: Text(
                      _iconError!,
                      style: theme.textTheme.bodySmall?.copyWith(color: scheme.error),
                    ),
                  ),
                ],
              ),
            ),
          const SizedBox(height: AppSpacing.s3),
          Row(
            children: [
              Expanded(
                child: BusyButton(
                  label: _isEdit ? l10n.adCatSaveButton : l10n.adCatAddButton,
                  busyLabel: l10n.adCatSaving,
                  isBusy: _saving,
                  onPressed: _save,
                ),
              ),
              const SizedBox(width: AppSpacing.s1),
              TextButton(
                onPressed: _saving ? null : () => Navigator.of(context).pop(),
                child: Text(l10n.adCatCancel),
              ),
            ],
          ),
        ],
      ),
    );
  }

  /// التصنيف الأساسي: أيقونته معروضة باهتة ومعاها سبب إنها ثابتة.
  Widget _lockedIcon(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Row(
      children: [
        Container(
          width: 56,
          height: 56,
          decoration: BoxDecoration(
            color: scheme.surfaceContainerHighest,
            borderRadius: BorderRadius.circular(AppRadius.md),
          ),
          child: Icon(
            categoryIcon(widget.category?.iconName ?? ''),
            color: scheme.onSurfaceVariant.withValues(alpha: 0.6),
          ),
        ),
        const SizedBox(width: AppSpacing.s2),
        Icon(Icons.lock_outline_rounded, size: 18, color: scheme.onSurfaceVariant),
        const SizedBox(width: AppSpacing.half + 2),
        Expanded(
          child: Text(
            l10n.adCatIconLocked,
            style: theme.textTheme.bodySmall
                ?.copyWith(color: scheme.onSurfaceVariant, height: 1.5),
          ),
        ),
      ],
    );
  }

  Widget _iconGrid(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final hasError = _iconError != null;

    return GridView.count(
      crossAxisCount: 4,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      mainAxisSpacing: AppSpacing.s1,
      crossAxisSpacing: AppSpacing.s1,
      childAspectRatio: 1.35,
      children: [
        for (final name in kCategoryPickerIcons)
          Semantics(
            label: name.replaceAll('_', ' '),
            button: true,
            selected: _icon == name,
            child: InkWell(
              onTap: _saving
                  ? null
                  : () => setState(() {
                        _icon = name;
                        _iconError = null;
                      }),
              borderRadius: BorderRadius.circular(AppRadius.md),
              child: Container(
                decoration: BoxDecoration(
                  color: _icon == name ? scheme.primaryContainer : scheme.surface,
                  borderRadius: BorderRadius.circular(AppRadius.md),
                  border: Border.all(
                    color: _icon == name
                        ? scheme.primary
                        : (hasError ? scheme.error : scheme.outlineVariant),
                    width: _icon == name || hasError ? 2 : 1,
                  ),
                ),
                child: Icon(
                  categoryIcon(name),
                  color: _icon == name
                      ? scheme.onPrimaryContainer
                      : scheme.onSurfaceVariant,
                ),
              ),
            ),
          ),
      ],
    );
  }
}
