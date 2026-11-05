import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/l10n_x.dart';
import '../../../core/router/app_router.dart';
import '../../../shared/widgets/wk_widgets.dart';
import '../application/booking_providers.dart';
import '../domain/booking_models.dart';
import 'booking_list_view.dart';

/// حجوزاتي (العميل): نشطة / مكتملة / ملغاة ومرفوضة. كل تبويب بيحمّل نفسه أول ما يتفتح.
class BookingsScreen extends ConsumerStatefulWidget {
  const BookingsScreen({super.key});

  @override
  ConsumerState<BookingsScreen> createState() => _BookingsScreenState();
}

class _BookingsScreenState extends ConsumerState<BookingsScreen> {
  @override
  void initState() {
    super.initState();
    // رجعنا للتبويب: القوايم اللي اتحمّلت قبل كده ممكن تكون قديمة (الصنايعي رد مثلًا)، فنحدّثها.
    // اللي لسه ما اتفتحتش بتتحمّل لوحدها أول ما تتفتح.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      if (ref.exists(activeBookingsProvider) &&
          ref.read(activeBookingsProvider).loaded) {
        ref.read(activeBookingsProvider.notifier).reload();
      }
      if (ref.exists(completedBookingsProvider) &&
          ref.read(completedBookingsProvider).loaded) {
        ref.read(completedBookingsProvider.notifier).reload();
      }
      if (ref.exists(closedBookingsProvider) &&
          ref.read(closedBookingsProvider).loaded) {
        ref.read(closedBookingsProvider.notifier).reload();
      }
    });
  }

  void _open(BuildContext context, BookingSummary booking) {
    context.push(AppRoutes.bookingDetail(booking.id));
  }

  Widget _empty(BuildContext context) {
    final l10n = context.l10n;
    return EmptyState(
      icon: Icons.calendar_month_outlined,
      title: l10n.bkEmptyTitle,
      body: l10n.bkEmptyBody,
      actionLabel: l10n.bkExplore,
      onAction: () => context.push(AppRoutes.workers),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: Text(l10n.bkListTitle),
          bottom: TabBar(
            tabs: [
              Tab(text: l10n.bkTabActive),
              Tab(text: l10n.bkTabCompleted),
              Tab(text: l10n.bkTabClosed),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            Consumer(
              builder: (context, ref, _) {
                final notifier = ref.read(activeBookingsProvider.notifier);
                return BookingListView(
                  state: ref.watch(activeBookingsProvider),
                  onRefresh: notifier.reload,
                  onLoadMore: notifier.loadMore,
                  forWorker: false,
                  onOpen: (b) => _open(context, b),
                  emptyBuilder: _empty,
                );
              },
            ),
            Consumer(
              builder: (context, ref, _) {
                final notifier = ref.read(completedBookingsProvider.notifier);
                return BookingListView(
                  state: ref.watch(completedBookingsProvider),
                  onRefresh: notifier.reload,
                  onLoadMore: notifier.loadMore,
                  forWorker: false,
                  onOpen: (b) => _open(context, b),
                  emptyBuilder: _empty,
                );
              },
            ),
            Consumer(
              builder: (context, ref, _) {
                final notifier = ref.read(closedBookingsProvider.notifier);
                return BookingListView(
                  state: ref.watch(closedBookingsProvider),
                  onRefresh: notifier.reload,
                  onLoadMore: notifier.loadMore,
                  forWorker: false,
                  onOpen: (b) => _open(context, b),
                  emptyBuilder: _empty,
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
