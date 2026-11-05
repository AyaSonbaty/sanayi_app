import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/l10n_x.dart';
import '../../../core/router/app_router.dart';
import '../../../shared/widgets/wk_widgets.dart';
import '../../booking/application/booking_providers.dart';
import '../../booking/domain/booking_models.dart';
import '../../booking/presentation/booking_list_view.dart';

/// قيم `?tab=` المسموحة في رابط الطلبات (لوحة التحكم بتفتح التبويب المناسب بيها).
abstract final class WorkerRequestTabs {
  static const pending = 'pending';
  static const accepted = 'accepted';
  static const inProgress = 'progress';
  static const done = 'done';

  static const order = [pending, accepted, inProgress, done];

  static int indexOf(String? tab) {
    final index = order.indexOf(tab ?? '');
    return index < 0 ? 0 : index;
  }
}

/// الطلبات (الصنايعي): جديدة / مقبولة / جارية / مكتملة.
class WorkerRequestsScreen extends ConsumerStatefulWidget {
  const WorkerRequestsScreen({super.key, this.initialTab});

  final String? initialTab;

  @override
  ConsumerState<WorkerRequestsScreen> createState() => _WorkerRequestsScreenState();
}

class _WorkerRequestsScreenState extends ConsumerState<WorkerRequestsScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TabController(
      length: WorkerRequestTabs.order.length,
      vsync: this,
      initialIndex: WorkerRequestTabs.indexOf(widget.initialTab),
    );

    // رجعنا للتبويب: القوايم اللي اتحمّلت قبل كده ممكن تكون قديمة (طلب جديد وصل مثلًا)، فنحدّثها.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      if (ref.exists(pendingRequestsProvider) &&
          ref.read(pendingRequestsProvider).loaded) {
        ref.read(pendingRequestsProvider.notifier).reload();
      }
      if (ref.exists(acceptedRequestsProvider) &&
          ref.read(acceptedRequestsProvider).loaded) {
        ref.read(acceptedRequestsProvider.notifier).reload();
      }
      if (ref.exists(inProgressRequestsProvider) &&
          ref.read(inProgressRequestsProvider).loaded) {
        ref.read(inProgressRequestsProvider.notifier).reload();
      }
      if (ref.exists(doneRequestsProvider) &&
          ref.read(doneRequestsProvider).loaded) {
        ref.read(doneRequestsProvider.notifier).reload();
      }
    });
  }

  @override
  void didUpdateWidget(covariant WorkerRequestsScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    // نفس الشاشة اتفتحت برابط تاني (?tab=...): نروح للتبويب الجديد.
    if (oldWidget.initialTab != widget.initialTab) {
      _controller.animateTo(WorkerRequestTabs.indexOf(widget.initialTab));
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _open(BookingSummary booking) {
    context.push(AppRoutes.workerRequestDetail(booking.id));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.rqTitle),
        bottom: TabBar(
          controller: _controller,
          isScrollable: true,
          tabAlignment: TabAlignment.start,
          tabs: [
            Tab(text: l10n.rqTabNew),
            Tab(text: l10n.rqTabAccepted),
            Tab(text: l10n.rqTabInProgress),
            Tab(text: l10n.rqTabDone),
          ],
        ),
      ),
      body: TabBarView(
        controller: _controller,
        children: [
          Consumer(
            builder: (context, ref, _) {
              final notifier = ref.read(pendingRequestsProvider.notifier);
              return BookingListView(
                state: ref.watch(pendingRequestsProvider),
                onRefresh: notifier.reload,
                onLoadMore: notifier.loadMore,
                forWorker: true,
                onOpen: _open,
                emptyBuilder: (context) => EmptyState(
                  icon: Icons.assignment_outlined,
                  title: l10n.rqEmptyNewTitle,
                  body: l10n.rqEmptyNewBody,
                  actionLabel: l10n.rqRefreshList,
                  onAction: notifier.reload,
                ),
              );
            },
          ),
          Consumer(
            builder: (context, ref, _) {
              final notifier = ref.read(acceptedRequestsProvider.notifier);
              return BookingListView(
                state: ref.watch(acceptedRequestsProvider),
                onRefresh: notifier.reload,
                onLoadMore: notifier.loadMore,
                forWorker: true,
                onOpen: _open,
                emptyBuilder: (context) => EmptyState(
                  icon: Icons.check_circle_outline_rounded,
                  title: l10n.rqEmptyAcceptedTitle,
                  body: l10n.rqEmptyAcceptedBody,
                ),
              );
            },
          ),
          Consumer(
            builder: (context, ref, _) {
              final notifier = ref.read(inProgressRequestsProvider.notifier);
              return BookingListView(
                state: ref.watch(inProgressRequestsProvider),
                onRefresh: notifier.reload,
                onLoadMore: notifier.loadMore,
                forWorker: true,
                onOpen: _open,
                emptyBuilder: (context) => EmptyState(
                  icon: Icons.build_outlined,
                  title: l10n.rqEmptyProgressTitle,
                  body: l10n.rqEmptyProgressBody,
                ),
              );
            },
          ),
          Consumer(
            builder: (context, ref, _) {
              final notifier = ref.read(doneRequestsProvider.notifier);
              return BookingListView(
                state: ref.watch(doneRequestsProvider),
                onRefresh: notifier.reload,
                onLoadMore: notifier.loadMore,
                forWorker: true,
                onOpen: _open,
                emptyBuilder: (context) => EmptyState(
                  icon: Icons.task_alt_rounded,
                  title: l10n.rqEmptyDoneTitle,
                  body: l10n.rqEmptyDoneBody,
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
