import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/format/cairo_time.dart';
import '../../../core/l10n_x.dart';
import '../../../core/router/app_router.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../shared/widgets/paged_list_body.dart';
import '../../../shared/widgets/picker_widgets.dart';
import '../../../shared/widgets/wk_widgets.dart';
import '../../catalog/data/catalog_repository.dart';
import '../../catalog/domain/catalog_models.dart';
import '../../catalog/presentation/category_icon.dart';
import '../application/discovery_providers.dart';
import '../domain/discovery_models.dart';
import 'worker_card.dart';
import 'worker_filter_sheet.dart';

/// البحث عن صنايعي: حقل بحث (بعد 400ms من آخر حرف)، شيبس للتخصص والمنطقة وأدنى تقييم،
/// وورقة «التصفية والترتيب». كل مرة الشاشة تتفتح بتبدأ بحث جديد بالفلتر اللي جاي من الرابط.
class WorkersSearchScreen extends ConsumerStatefulWidget {
  const WorkersSearchScreen({
    super.key,
    this.initialCategoryId,
    this.initialAreaId,
    this.autofocusSearch = false,
  });

  final String? initialCategoryId;
  final String? initialAreaId;
  final bool autofocusSearch;

  @override
  ConsumerState<WorkersSearchScreen> createState() => _WorkersSearchScreenState();
}

class _WorkersSearchScreenState extends ConsumerState<WorkersSearchScreen> {
  static const _debounceDelay = Duration(milliseconds: 400);

  final _search = TextEditingController();
  Timer? _debounce;
  bool _queryTooShort = false;

  @override
  void initState() {
    super.initState();
    // تعديل الـ providers ممنوع أثناء بناء الشجرة، فبننتظر أول frame.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      // نبدأ بنتايج فاضية علشان نتايج بحث قديم ما تظهرش لحظة.
      ref.invalidate(workerSearchProvider);
      ref.read(workerFilterProvider.notifier).set(
            WorkerFilter(
              categoryId: widget.initialCategoryId,
              areaId: widget.initialAreaId,
            ),
          );
      ref.read(workerSearchProvider.notifier).reload();
    });
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _search.dispose();
    super.dispose();
  }

  void _apply(WorkerFilter filter) {
    ref.read(workerFilterProvider.notifier).set(filter);
    ref.read(workerSearchProvider.notifier).reload();
  }

  void _onQueryChanged(String value) {
    _debounce?.cancel();
    final text = value.trim();

    // setState دايمًا علشان زرار المسح في الحقل يظهر ويختفي مع الكتابة.
    // حرف واحد مش كفاية: نعرض الرسالة ونسيب النتايج زي ما هي.
    setState(() => _queryTooShort = text.length == 1);
    if (text.length == 1) return;

    _debounce = Timer(_debounceDelay, () {
      if (!mounted) return;
      final current = ref.read(workerFilterProvider);
      if ((current.query ?? '') == text) return;
      _apply(
        text.isEmpty ? current.copyWith(clearQuery: true) : current.copyWith(query: text),
      );
    });
  }

  void _clearAll() {
    _debounce?.cancel();
    _search.clear();
    setState(() => _queryTooShort = false);
    _apply(const WorkerFilter());
  }

  Catalog? _catalog() {
    final loaded = ref.read(catalogProvider);
    if (loaded.data == null) {
      // لسه ما اتحمّلش (أو فشل): نعيد المحاولة وبعدين يضغط تاني.
      ref.read(catalogProvider.notifier).reload();
    }
    return loaded.data;
  }

  Future<void> _pickCategory() async {
    final catalog = _catalog();
    if (catalog == null) return;
    final l10n = context.l10n;
    final arabic = Localizations.localeOf(context).languageCode == 'ar';
    final current = ref.read(workerFilterProvider);

    final pick = await showOptionSheet<String>(
      context,
      title: l10n.custChipCategory,
      selected: current.categoryId,
      options: [
        SheetOption<String>(value: null, label: l10n.custAllCategories),
        for (final c in catalog.categories)
          SheetOption<String>(
            value: c.id,
            label: c.name(arabic: arabic),
            icon: categoryIcon(c.iconName),
          ),
      ],
    );
    if (pick == null) return;
    _apply(
      pick.value == null
          ? current.copyWith(clearCategory: true)
          : current.copyWith(categoryId: pick.value),
    );
  }

  Future<void> _pickArea() async {
    final catalog = _catalog();
    if (catalog == null) return;
    final l10n = context.l10n;
    final arabic = Localizations.localeOf(context).languageCode == 'ar';
    final current = ref.read(workerFilterProvider);

    final pick = await showOptionSheet<String>(
      context,
      title: l10n.custChipArea,
      selected: current.areaId,
      options: [
        SheetOption<String>(value: null, label: l10n.custAllAreas),
        for (final a in catalog.areas)
          SheetOption<String>(value: a.id, label: a.name(arabic: arabic)),
      ],
    );
    if (pick == null) return;
    _apply(
      pick.value == null
          ? current.copyWith(clearArea: true)
          : current.copyWith(areaId: pick.value),
    );
  }

  Future<void> _pickRating() async {
    final l10n = context.l10n;
    final current = ref.read(workerFilterProvider);

    final pick = await showOptionSheet<int>(
      context,
      title: l10n.custFilterMinRating,
      selected: current.minRating,
      options: [
        SheetOption<int>(value: null, label: l10n.custMinRatingAny),
        SheetOption<int>(value: 3, label: l10n.custMinRating3),
        SheetOption<int>(value: 4, label: l10n.custMinRating4),
      ],
    );
    if (pick == null) return;
    _apply(
      pick.value == null
          ? current.copyWith(clearMinRating: true)
          : current.copyWith(minRating: pick.value),
    );
  }

  Future<void> _openFilterSheet() async {
    final catalog = _catalog();
    final result = await showWorkerFilterSheet(
      context,
      current: ref.read(workerFilterProvider),
      areas: catalog?.areas ?? const <CatalogArea>[],
    );
    if (result == null || !mounted) return;
    _apply(result);
  }

  String _countText(int total) {
    final l10n = context.l10n;
    return switch (pluralForm(total)) {
      PluralForm.one => l10n.custResultsOne,
      PluralForm.two => l10n.custResultsTwo,
      PluralForm.few => l10n.custResultsFew(total),
      PluralForm.many => l10n.custResultsMany(total),
    };
  }

  Widget _chip({
    required String label,
    required bool selected,
    required VoidCallback onTap,
  }) {
    return FilterChip(
      label: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(label),
          const SizedBox(width: AppSpacing.half),
          const Icon(Icons.expand_more_rounded, size: 18),
        ],
      ),
      selected: selected,
      showCheckmark: false,
      onSelected: (_) => onTap(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final arabic = Localizations.localeOf(context).languageCode == 'ar';

    final filter = ref.watch(workerFilterProvider);
    final state = ref.watch(workerSearchProvider);
    final notifier = ref.read(workerSearchProvider.notifier);
    final catalog = ref.watch(catalogProvider).data;

    final categoryName = filter.categoryId == null
        ? null
        : catalog?.categoryById(filter.categoryId!)?.name(arabic: arabic);
    final areaName = filter.areaId == null
        ? null
        : catalog?.areaById(filter.areaId!)?.name(arabic: arabic);
    final ratingName = switch (filter.minRating) {
      3 => l10n.custMinRating3,
      4 => l10n.custMinRating4,
      _ => null,
    };

    return Scaffold(
      appBar: AppBar(title: Text(l10n.custSearchTitle)),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.formPadding,
              AppSpacing.s1,
              AppSpacing.formPadding,
              0,
            ),
            child: TextField(
              controller: _search,
              autofocus: widget.autofocusSearch,
              textInputAction: TextInputAction.search,
              onChanged: _onQueryChanged,
              decoration: InputDecoration(
                labelText: l10n.custSearchLabel,
                hintText: l10n.custSearchHint,
                errorText: _queryTooShort ? l10n.custSearchTooShort : null,
                prefixIcon: const Icon(Icons.search_rounded),
                suffixIcon: _search.text.isEmpty
                    ? null
                    : IconButton(
                        tooltip: l10n.custSearchClear,
                        icon: const Icon(Icons.close_rounded),
                        onPressed: () {
                          _search.clear();
                          _onQueryChanged('');
                        },
                      ),
              ),
            ),
          ),
          SizedBox(
            height: 56,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.formPadding,
                vertical: AppSpacing.s1,
              ),
              children: [
                _chip(
                  label: categoryName ?? l10n.custChipCategory,
                  selected: filter.categoryId != null,
                  onTap: _pickCategory,
                ),
                const SizedBox(width: AppSpacing.s1),
                _chip(
                  label: areaName ?? l10n.custChipArea,
                  selected: filter.areaId != null,
                  onTap: _pickArea,
                ),
                const SizedBox(width: AppSpacing.s1),
                _chip(
                  label: ratingName ?? l10n.custChipRating,
                  selected: filter.minRating != null,
                  onTap: _pickRating,
                ),
                const SizedBox(width: AppSpacing.s1),
                ActionChip(
                  avatar: const Icon(Icons.tune_rounded, size: 18),
                  label: Text(l10n.custFilterTitle),
                  onPressed: _openFilterSheet,
                ),
              ],
            ),
          ),
          Expanded(
            child: PagedListBody<WorkerSummary>(
              state: state,
              onRefresh: notifier.reload,
              onLoadMore: notifier.loadMore,
              header: Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.s1),
                child: Text(
                  _countText(state.total),
                  style: theme.textTheme.labelLarge
                      ?.copyWith(color: theme.colorScheme.onSurfaceVariant),
                ),
              ),
              emptyBuilder: (context) => EmptyState(
                icon: Icons.search_off_rounded,
                title: l10n.custEmptyTitle,
                body: l10n.custEmptyBody,
                actionLabel: filter.isFiltered ? l10n.custClearFilters : null,
                onAction: filter.isFiltered ? _clearAll : null,
              ),
              rowsBuilder: (context, items) => [
                for (final worker in items) ...[
                  WorkerCard(
                    worker: worker,
                    onTap: () => context.push(AppRoutes.workerProfile(worker.id)),
                  ),
                  rowGap,
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
