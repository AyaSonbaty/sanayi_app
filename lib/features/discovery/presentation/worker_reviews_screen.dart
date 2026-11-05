import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/l10n_x.dart';
import '../../../shared/widgets/paged_list_body.dart';
import '../../../shared/widgets/wk_widgets.dart';
import '../application/discovery_providers.dart';
import '../domain/discovery_models.dart';
import 'review_tile.dart';

/// «كل التقييمات»: قايمة بسيطة بصفحات (الشاشة دي مش مرسومة في التصميم، متبنية على شكل التقييمات في الملف).
class WorkerReviewsScreen extends ConsumerStatefulWidget {
  const WorkerReviewsScreen({super.key, required this.workerId});

  final String workerId;

  @override
  ConsumerState<WorkerReviewsScreen> createState() => _WorkerReviewsScreenState();
}

class _WorkerReviewsScreenState extends ConsumerState<WorkerReviewsScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      ref.invalidate(workerReviewsProvider);
      ref.read(reviewsTargetProvider.notifier).set(widget.workerId);
      ref.read(workerReviewsProvider.notifier).reload();
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final state = ref.watch(workerReviewsProvider);
    final notifier = ref.read(workerReviewsProvider.notifier);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.custAllReviewsTitle)),
      body: PagedListBody<WorkerReview>(
        state: state,
        onRefresh: notifier.reload,
        onLoadMore: notifier.loadMore,
        emptyBuilder: (context) => EmptyState(
          icon: Icons.rate_review_outlined,
          title: l10n.custNoReviewsTitle,
          body: l10n.custNoReviewsBody,
        ),
        rowsBuilder: (context, items) => [
          for (final review in items) ...[
            ReviewTile(review: review),
            rowGap,
          ],
        ],
      ),
    );
  }
}
