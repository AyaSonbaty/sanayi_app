import 'package:flutter/material.dart';

import '../../../shared/widgets/paged_list_body.dart';
import '../../shared/application/paged_notifier.dart';
import '../domain/booking_models.dart';
import 'booking_card.dart';

/// قايمة كروت حجوزات بصفحات، بتتستخدم في تبويبات العميل والصنايعي.
/// الحالة والدوال بتيجي من برا علشان نفس الودجت يخدم كل التبويبات.
class BookingListView extends StatelessWidget {
  const BookingListView({
    super.key,
    required this.state,
    required this.onRefresh,
    required this.onLoadMore,
    required this.forWorker,
    required this.onOpen,
    required this.emptyBuilder,
  });

  final PagedState<BookingSummary> state;
  final Future<void> Function() onRefresh;
  final VoidCallback onLoadMore;
  final bool forWorker;
  final void Function(BookingSummary booking) onOpen;
  final Widget Function(BuildContext context) emptyBuilder;

  @override
  Widget build(BuildContext context) {
    return PagedListBody<BookingSummary>(
      state: state,
      onRefresh: onRefresh,
      onLoadMore: onLoadMore,
      emptyBuilder: emptyBuilder,
      rowsBuilder: (context, items) => [
        for (final booking in items) ...[
          BookingCard(
            booking: booking,
            forWorker: forWorker,
            onTap: () => onOpen(booking),
          ),
          rowGap,
        ],
      ],
    );
  }
}
