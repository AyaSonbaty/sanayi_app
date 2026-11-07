import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/api_client.dart';
import '../../../core/network/providers.dart';
import '../../booking/domain/booking_models.dart';

/// إرسال التقييم وتعديله. الاتنين بيرجّعوا الحجز بعد التحديث (فيه التقييم والإجراءات الجديدة).
class ReviewRepository {
  ReviewRepository(this._api);

  final ApiClient _api;

  Future<BookingDetail> create(String bookingId, {required int rating, String? comment}) async =>
      BookingDetail.fromJson(
        await _api.postJson(
          '/bookings/$bookingId/review',
          data: {'rating': rating, 'comment': comment},
        ),
      );

  Future<BookingDetail> update(String bookingId, {required int rating, String? comment}) async =>
      BookingDetail.fromJson(
        await _api.putJson(
          '/bookings/$bookingId/review',
          data: {'rating': rating, 'comment': comment},
        ),
      );
}

final reviewRepositoryProvider = Provider<ReviewRepository>(
  (ref) => ReviewRepository(ref.watch(apiClientProvider)),
);
