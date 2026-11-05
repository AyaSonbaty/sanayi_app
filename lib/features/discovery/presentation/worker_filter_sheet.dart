import 'package:flutter/material.dart';

import '../../../core/l10n_x.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../shared/widgets/wk_widgets.dart';
import '../../catalog/domain/catalog_models.dart';
import '../domain/discovery_models.dart';

/// ورقة «التصفية والترتيب»: الترتيب والمنطقة وأدنى تقييم. بترجّع الفلتر الجديد أو null لو قفلها.
/// التخصص والنص بيتعدلوا من برا (الشيبس وحقل البحث)، فبيتحفظوا زي ما هم.
Future<WorkerFilter?> showWorkerFilterSheet(
  BuildContext context, {
  required WorkerFilter current,
  required List<CatalogArea> areas,
}) {
  return showModalBottomSheet<WorkerFilter>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (_) => _FilterSheet(current: current, areas: areas),
  );
}

class _FilterSheet extends StatefulWidget {
  const _FilterSheet({required this.current, required this.areas});

  final WorkerFilter current;
  final List<CatalogArea> areas;

  @override
  State<_FilterSheet> createState() => _FilterSheetState();
}

class _FilterSheetState extends State<_FilterSheet> {
  late WorkerSort _sort = widget.current.sort;
  late String? _areaId = widget.current.areaId;
  late int? _minRating = widget.current.minRating;

  void _clear() {
    setState(() {
      _sort = WorkerSort.rating;
      _areaId = null;
      _minRating = null;
    });
  }

  void _apply() {
    final base = widget.current;
    Navigator.of(context).pop(
      WorkerFilter(
        categoryId: base.categoryId,
        query: base.query,
        sort: _sort,
        areaId: _areaId,
        minRating: _minRating,
      ),
    );
  }

  Widget _section(String title, List<Widget> chips) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.s2),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: theme.textTheme.titleSmall),
          const SizedBox(height: AppSpacing.s1),
          Wrap(
            spacing: AppSpacing.s1,
            runSpacing: AppSpacing.s1,
            children: chips,
          ),
        ],
      ),
    );
  }

  Widget _chip(String label, bool selected, VoidCallback onTap) => ChoiceChip(
        label: Text(label),
        selected: selected,
        showCheckmark: false,
        onSelected: (_) => onTap(),
      );

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final arabic = Localizations.localeOf(context).languageCode == 'ar';

    return SafeArea(
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.sizeOf(context).height * 0.85,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.formPadding),
              child: Text(l10n.custFilterTitle, style: theme.textTheme.titleLarge),
            ),
            const SizedBox(height: AppSpacing.s2),
            Flexible(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.formPadding),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _section(l10n.custSortBy, [
                      _chip(
                        l10n.custSortRating,
                        _sort == WorkerSort.rating,
                        () => setState(() => _sort = WorkerSort.rating),
                      ),
                      _chip(
                        l10n.custSortPrice,
                        _sort == WorkerSort.priceFrom,
                        () => setState(() => _sort = WorkerSort.priceFrom),
                      ),
                      _chip(
                        l10n.custSortName,
                        _sort == WorkerSort.name,
                        () => setState(() => _sort = WorkerSort.name),
                      ),
                    ]),
                    _section(l10n.custFilterArea, [
                      _chip(
                        l10n.custAllAreas,
                        _areaId == null,
                        () => setState(() => _areaId = null),
                      ),
                      for (final area in widget.areas)
                        _chip(
                          area.name(arabic: arabic),
                          _areaId == area.id,
                          () => setState(() => _areaId = area.id),
                        ),
                    ]),
                    _section(l10n.custFilterMinRating, [
                      _chip(
                        l10n.custMinRatingAny,
                        _minRating == null,
                        () => setState(() => _minRating = null),
                      ),
                      _chip(
                        l10n.custMinRating3,
                        _minRating == 3,
                        () => setState(() => _minRating = 3),
                      ),
                      _chip(
                        l10n.custMinRating4,
                        _minRating == 4,
                        () => setState(() => _minRating = 4),
                      ),
                    ]),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.formPadding,
                AppSpacing.s1,
                AppSpacing.formPadding,
                AppSpacing.formPadding,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  BusyButton(label: l10n.custFilterApply, onPressed: _apply),
                  const SizedBox(height: AppSpacing.s1),
                  TextButton(
                    onPressed: _clear,
                    style: TextButton.styleFrom(
                      minimumSize: const Size.fromHeight(AppSpacing.minTouchTarget),
                    ),
                    child: Text(l10n.custFilterClear),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
