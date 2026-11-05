import 'package:flutter/material.dart';

import '../../core/l10n_x.dart';
import '../../core/theme/app_tokens.dart';
import '../../features/shared/application/paged_notifier.dart';
import 'wk_widgets.dart';

/// جسم قايمة بصفحات: تحميل، خطأ، فاضية، سحب للتحديث، وتحميل المزيد لما توصل لآخر القايمة.
/// الصفوف بتتبني من [rowsBuilder] (ممكن تحتوي عناوين مجموعات زي «اليوم» و«أمس»).
class PagedListBody<T> extends StatelessWidget {
  const PagedListBody({
    super.key,
    required this.state,
    required this.onRefresh,
    required this.onLoadMore,
    required this.rowsBuilder,
    required this.emptyBuilder,
    this.padding = const EdgeInsets.all(AppSpacing.formPadding),
    this.header,
  });

  final PagedState<T> state;
  final Future<void> Function() onRefresh;
  final VoidCallback onLoadMore;
  final List<Widget> Function(BuildContext context, List<T> items) rowsBuilder;
  final Widget Function(BuildContext context) emptyBuilder;
  final EdgeInsetsGeometry padding;

  /// عنصر ثابت فوق الصفوف (مثلًا «12 صنايعي في دمياط»).
  final Widget? header;

  @override
  Widget build(BuildContext context) {
    // أول تحميل أو فشل من غير بيانات.
    if (!state.loaded) {
      if (state.error != null) {
        return _Scrollable(
          child: LoadErrorView(error: state.error!, onRetry: onRefresh),
        );
      }
      return const LoadingView();
    }

    if (state.isEmpty) {
      return RefreshIndicator(
        onRefresh: onRefresh,
        child: _Scrollable(child: emptyBuilder(context)),
      );
    }

    final l10n = context.l10n;
    final rows = rowsBuilder(context, state.typed());

    final children = <Widget>[
      if (state.error != null) ...[
        NoticeBanner(
          message: state.error!.isOffline ? l10n.wkOffline : l10n.pagedStale,
          kind: NoticeKind.info,
          icon: state.error!.isOffline ? Icons.wifi_off_rounded : null,
          actionLabel: l10n.wkRetry,
          onAction: onRefresh,
        ),
        const SizedBox(height: AppSpacing.s2),
      ],
      ?header,      ...rows,
      if (state.isLoadingMore)
        Padding(
          padding: const EdgeInsets.all(AppSpacing.s2),
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const SizedBox(
                  width: 24,
                  height: 24,
                  child: CircularProgressIndicator(strokeWidth: 2.4),
                ),
                const SizedBox(height: AppSpacing.s1),
                Text(
                  l10n.pagedLoadingMore,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
          ),
        )
      else if (state.loadMoreError != null)
        Center(
          child: TextButton(
            onPressed: onLoadMore,
            child: Text(l10n.wkRetry),
          ),
        ),
    ];

    return NotificationListener<ScrollNotification>(
      onNotification: (notification) {
        if (notification.metrics.extentAfter < 240 &&
            state.hasMore &&
            !state.isLoadingMore &&
            state.loadMoreError == null) {
          onLoadMore();
        }
        return false;
      },
      child: RefreshIndicator(
        onRefresh: onRefresh,
        child: ListView.builder(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: padding,
          itemCount: children.length,
          itemBuilder: (context, index) => children[index],
        ),
      ),
    );
  }
}

/// بيخلّي المحتوى القصير (حالة فاضية أو خطأ) قابل للسحب علشان RefreshIndicator يشتغل.
class _Scrollable extends StatelessWidget {
  const _Scrollable({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) => SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        child: ConstrainedBox(
          constraints: BoxConstraints(minHeight: constraints.maxHeight),
          child: Center(child: child),
        ),
      ),
    );
  }
}

/// مسافة بين صفوف القايمة.
const Widget rowGap = SizedBox(height: AppSpacing.s1 + AppSpacing.half);
