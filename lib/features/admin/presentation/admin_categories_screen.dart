import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/l10n_x.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../l10n/app_localizations.dart';
import '../../../shared/widgets/bottom_action_bar.dart';
import '../../../shared/widgets/wk_widgets.dart';
import '../../booking/presentation/booking_sheets.dart';
import '../../catalog/data/catalog_repository.dart';
import '../../catalog/presentation/category_icon.dart';
import '../application/admin_category_providers.dart';
import '../data/admin_category_repository.dart';
import '../domain/admin_category_models.dart';
import 'category_sheet.dart';

/// إدارة التصنيفات: إضافة وتعديل الاسم وتفعيل/تعطيل. التعطيل بيخفي التصنيف عن العملاء بس،
/// والحجوزات الحالية وتخصصات الصنايعية بتفضل زي ما هي.
class AdminCategoriesScreen extends ConsumerStatefulWidget {
  const AdminCategoriesScreen({super.key});

  @override
  ConsumerState<AdminCategoriesScreen> createState() =>
      _AdminCategoriesScreenState();
}

class _AdminCategoriesScreenState extends ConsumerState<AdminCategoriesScreen> {
  final Set<String> _busy = {};

  /// آخر تغيير فشل حفظه، علشان «إعادة المحاولة» تكرره.
  VoidCallback? _failedAction;

  @override
  void initState() {
    super.initState();
    // أول فتح: الـ Provider بيحمّل لوحده. من التاني: نحدّث القايمة والمعروض قديم لحد ما توصل.
    Future<void>.microtask(() {
      if (!mounted) return;
      if (ref.read(adminCategoriesProvider).hasData) {
        ref.read(adminCategoriesProvider.notifier).reload();
      }
    });
  }

  Future<void> _reload() => ref.read(adminCategoriesProvider.notifier).reload();

  void _announce(String message, {SnackBarAction? action}) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message), action: action));
  }

  /// بعد أي تغيير: قايمة العملاء ومناطق التسجيل لازم تتحمّل من جديد.
  void _changed(AdminCategory category) {
    ref.read(adminCategoriesProvider.notifier).apply(category);
    ref.invalidate(catalogProvider);
  }

  String _nameOf(AdminCategory category) => category.name(
        arabic: Localizations.localeOf(context).languageCode == 'ar',
      );

  Future<void> _onToggle(AdminCategory category, bool value) async {
    if (value) {
      await _setActive(category, true);
      return;
    }

    final l10n = context.l10n;
    final confirmed = await showConfirmDialog(
      context,
      title: l10n.adCatDeactivateTitle(_nameOf(category)),
      body: l10n.adCatDeactivateBody,
      confirmLabel: l10n.adCatDeactivateConfirm,
      cancelLabel: l10n.adCatCancel,
    );
    if (!confirmed || !mounted) return;
    await _setActive(category, false);
  }

  Future<void> _setActive(AdminCategory category, bool active) async {
    final l10n = context.l10n;
    setState(() {
      _busy.add(category.id);
      _failedAction = null;
    });

    try {
      final saved = await ref
          .read(adminCategoryRepositoryProvider)
          .setActive(category.id, active: active);
      _changed(saved);
      if (!mounted) return;
      setState(() => _busy.remove(category.id));

      final name = _nameOf(saved);
      if (active) {
        _announce(l10n.adCatActivatedSnack(name));
      } else {
        _announce(
          l10n.adCatDeactivatedSnack(name),
          action: SnackBarAction(
            label: l10n.adCatUndo,
            onPressed: () => _setActive(saved, true),
          ),
        );
      }
    } on ApiException {
      if (!mounted) return;
      setState(() {
        _busy.remove(category.id);
        _failedAction = () => _setActive(category, active);
      });
    }
  }

  Future<void> _add() async {
    final saved = await showCategorySheet(context);
    if (saved == null || !mounted) return;
    _changed(saved);
    setState(() => _failedAction = null);
    _announce(context.l10n.adCatAddedSnack(_nameOf(saved)));
  }

  Future<void> _edit(AdminCategory category) async {
    final saved = await showCategorySheet(context, category: category);
    if (saved == null || !mounted) return;
    _changed(saved);
    setState(() => _failedAction = null);
    _announce(context.l10n.adCatEditedSnack);
  }

  String _countText(AppLocalizations l10n, int total, int active) {
    if (active != total) return l10n.adCatActiveOf(active, total);
    if (total == 1) return l10n.adCatCountOne;
    if (total == 2) return l10n.adCatCountTwo;
    if (total <= 10) return l10n.adCatCountFew(total);
    return l10n.adCatCountMany(total);
  }

  Widget _buildBody({
    required List<AdminCategory>? categories,
    required bool loadFailed,
    required bool offline,
    required bool staleError,
  }) {
    final l10n = context.l10n;

    if (loadFailed) {
      return EmptyState(
        icon: ref.read(adminCategoriesProvider).error?.isOffline == true
            ? Icons.wifi_off_rounded
            : Icons.error_outline_rounded,
        title: l10n.adCatLoadErrorTitle,
        body: l10n.adCatLoadErrorBody,
        actionLabel: l10n.wkRetry,
        onAction: _reload,
      );
    }

    if (categories == null) return const _Skeleton();

    return RefreshIndicator(
      onRefresh: _reload,
      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.all(AppSpacing.formPadding),
        children: [
          if (offline || staleError) ...[
            NoticeBanner(
              message: offline ? l10n.adCatOffline : l10n.adCatLoadErrorBody,
              icon: offline ? Icons.wifi_off_rounded : null,
              actionLabel: l10n.wkRetry,
              onAction: _reload,
            ),
            const SizedBox(height: AppSpacing.s2),
          ],
          Text(
            _countText(
              l10n,
              categories.length,
              categories.where((c) => c.isActive).length,
            ),
            style: Theme.of(context).textTheme.titleSmall,
          ),
          const SizedBox(height: AppSpacing.s1),
          for (final category in categories) ...[
            _CategoryTile(
              category: category,
              name: _nameOf(category),
              enabled: !offline && !_busy.contains(category.id),
              onToggle: (value) => _onToggle(category, value),
              onEdit: () => _edit(category),
            ),
            const SizedBox(height: AppSpacing.s1),
          ],
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final load = ref.watch(adminCategoriesProvider);
    final categories = load.data;

    final loadFailed = categories == null && load.error != null;
    final offline = categories != null && load.error?.isOffline == true;
    final staleError = categories != null && load.error != null && !offline;
    final failedAction = _failedAction;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.adNavCategories)),
      body: _buildBody(
        categories: categories,
        loadFailed: loadFailed,
        offline: offline,
        staleError: staleError,
      ),
      bottomNavigationBar: loadFailed
          ? null
          : BottomActionBar(
              children: [
                if (failedAction != null) ...[
                  NoticeBanner(
                    message: l10n.adCatSaveFailed,
                    actionLabel: l10n.wkRetry,
                    onAction: () {
                      setState(() => _failedAction = null);
                      failedAction();
                    },
                  ),
                  const SizedBox(height: AppSpacing.s1),
                ],
                BusyButton(
                  label: l10n.adCatAdd,
                  onPressed: (categories == null || offline) ? null : _add,
                ),
              ],
            ),
    );
  }
}

class _CategoryTile extends StatelessWidget {
  const _CategoryTile({
    required this.category,
    required this.name,
    required this.enabled,
    required this.onToggle,
    required this.onEdit,
  });

  final AdminCategory category;
  final String name;
  final bool enabled;
  final ValueChanged<bool> onToggle;
  final VoidCallback onEdit;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final active = category.isActive;

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.s2,
        vertical: AppSpacing.s1 + AppSpacing.half,
      ),
      decoration: BoxDecoration(
        color: scheme.surface,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: scheme.outlineVariant),
      ),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: active
                  ? scheme.primaryContainer
                  : scheme.surfaceContainerHighest,
              shape: BoxShape.circle,
            ),
            child: Icon(
              categoryIcon(category.iconName),
              color: active
                  ? scheme.onPrimaryContainer
                  : scheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(width: AppSpacing.s2),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: theme.textTheme.titleMedium),
                const SizedBox(height: 2),
                Text(
                  active ? l10n.adCatActive : l10n.adCatInactive,
                  style: theme.textTheme.bodySmall
                      ?.copyWith(color: scheme.onSurfaceVariant),
                ),
              ],
            ),
          ),
          Semantics(
            label: l10n.adCatToggleLabel(name),
            child: Switch(
              value: active,
              onChanged: enabled ? onToggle : null,
            ),
          ),
          IconButton(
            tooltip: l10n.adCatEditTooltip,
            onPressed: enabled ? onEdit : null,
            icon: const Icon(Icons.edit_outlined),
          ),
        ],
      ),
    );
  }
}

/// هيكل التحميل: كروت رمادية بنفس شكل الصفوف.
class _Skeleton extends StatelessWidget {
  const _Skeleton();

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final block = scheme.surfaceContainerHighest;

    Widget bar(double width) => Container(
          width: width,
          height: 12,
          decoration: BoxDecoration(
            color: block,
            borderRadius: BorderRadius.circular(AppRadius.full),
          ),
        );

    return ListView(
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.all(AppSpacing.formPadding),
      children: [
        for (var i = 0; i < 6; i++) ...[
          Container(
            height: 72,
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s2),
            decoration: BoxDecoration(
              color: scheme.surface,
              borderRadius: BorderRadius.circular(AppRadius.lg),
              border: Border.all(color: scheme.outlineVariant),
            ),
            child: Row(
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(color: block, shape: BoxShape.circle),
                ),
                const SizedBox(width: AppSpacing.s2),
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    bar(120),
                    const SizedBox(height: AppSpacing.s1),
                    bar(80),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.s1),
        ],
      ],
    );
  }
}
