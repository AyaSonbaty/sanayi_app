import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../notifications/application/notification_providers.dart';
import '../../shared/application/load_notifier.dart';
import '../../shared/application/paged_notifier.dart';
import '../../worker/application/worker_providers.dart';
import '../data/booking_repository.dart';
import '../domain/booking_models.dart';

/// قايمة حجوزات بحالة معيّنة. كل تبويب له Provider خاص بيه (من غير family علشان نبقى بسيطين).
abstract class BookingListNotifier extends PagedNotifier<BookingSummary> {
  /// active أو closed أو اسم حالة.
  String get status;

  @override
  String idOf(BookingSummary item) => item.id;

  @override
  Future<PageResult<BookingSummary>> fetchPage(int page, int pageSize) async {
    final result = await ref
        .read(bookingRepositoryProvider)
        .list(status: status, page: page, pageSize: pageSize);
    return PageResult(items: result.items, total: result.total);
  }
}

// ───── العميل: نشطة / مكتملة / ملغاة ومرفوضة ─────

class ActiveBookingsNotifier extends BookingListNotifier {
  @override
  String get status => 'active';
}

class CompletedBookingsNotifier extends BookingListNotifier {
  @override
  String get status => 'Completed';
}

class ClosedBookingsNotifier extends BookingListNotifier {
  @override
  String get status => 'closed';
}

final activeBookingsProvider =
    NotifierProvider<ActiveBookingsNotifier, PagedState<BookingSummary>>(
  ActiveBookingsNotifier.new,
);

final completedBookingsProvider =
    NotifierProvider<CompletedBookingsNotifier, PagedState<BookingSummary>>(
  CompletedBookingsNotifier.new,
);

final closedBookingsProvider =
    NotifierProvider<ClosedBookingsNotifier, PagedState<BookingSummary>>(
  ClosedBookingsNotifier.new,
);

// ───── الصنايعي: جديدة / مقبولة / جارية / مكتملة ─────

class PendingRequestsNotifier extends BookingListNotifier {
  @override
  String get status => 'Pending';
}

class AcceptedRequestsNotifier extends BookingListNotifier {
  @override
  String get status => 'Accepted';
}

class InProgressRequestsNotifier extends BookingListNotifier {
  @override
  String get status => 'InProgress';
}

class DoneRequestsNotifier extends BookingListNotifier {
  @override
  String get status => 'Completed';
}

final pendingRequestsProvider =
    NotifierProvider<PendingRequestsNotifier, PagedState<BookingSummary>>(
  PendingRequestsNotifier.new,
);

final acceptedRequestsProvider =
    NotifierProvider<AcceptedRequestsNotifier, PagedState<BookingSummary>>(
  AcceptedRequestsNotifier.new,
);

final inProgressRequestsProvider =
    NotifierProvider<InProgressRequestsNotifier, PagedState<BookingSummary>>(
  InProgressRequestsNotifier.new,
);

final doneRequestsProvider =
    NotifierProvider<DoneRequestsNotifier, PagedState<BookingSummary>>(
  DoneRequestsNotifier.new,
);

// ───── الرئيسية: أقرب حجز نشط للعميل ─────

class HomeActiveBookingNotifier extends LoadNotifier<List<BookingSummary>> {
  @override
  Future<List<BookingSummary>> fetch() async {
    final page = await ref
        .read(bookingRepositoryProvider)
        .list(status: 'active', page: 1, pageSize: 1);
    return page.items;
  }
}

final homeActiveBookingProvider =
    NotifierProvider<HomeActiveBookingNotifier, Load<List<BookingSummary>>>(
  HomeActiveBookingNotifier.new,
);

/// بعد أي إجراء بيغيّر حالة حجز: كل القوايم واللوحة والإشعارات تتحمّل من جديد.
/// (invalidate بيخلّي كل قايمة تتحمّل أول ما تتفتح تاني، فمفيش بيانات قديمة.)
void refreshBookingData(WidgetRef ref) {
  ref.invalidate(activeBookingsProvider);
  ref.invalidate(completedBookingsProvider);
  ref.invalidate(closedBookingsProvider);
  ref.invalidate(pendingRequestsProvider);
  ref.invalidate(acceptedRequestsProvider);
  ref.invalidate(inProgressRequestsProvider);
  ref.invalidate(doneRequestsProvider);
  ref.invalidate(homeActiveBookingProvider);
  ref.invalidate(workerDashboardProvider);
  ref.read(unreadCountProvider.notifier).refresh();
}
