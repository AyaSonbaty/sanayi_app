import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/api_client.dart';
import '../../../core/network/providers.dart';
import '../domain/booking_models.dart';

/// كل مكالمات الحجز للـ API (للعميل والصنايعي). الشاشات ما بتكلّمش dio مباشرة.
class BookingRepository {
  BookingRepository(this._api);

  final ApiClient _api;

  /// [status]: active أو closed أو اسم حالة (Pending, Accepted, InProgress, Completed...).
  Future<BookingPage> list({
    required String status,
    required int page,
    required int pageSize,
  }) async =>
      BookingPage.fromJson(
        await _api.getJson(
          '/bookings',
          query: {'status': status, 'page': page, 'pageSize': pageSize},
        ),
      );

  Future<BookingDetail> get(String id) async =>
      BookingDetail.fromJson(await _api.getJson('/bookings/$id'));

  /// [requestedAt] لحظة حقيقية (UTC). التحويل من ساعة القاهرة بيتم قبل النداء.
  Future<BookingDetail> create({
    required String workerId,
    required String categoryId,
    required String areaId,
    required String address,
    required String description,
    required DateTime requestedAt,
  }) async =>
      BookingDetail.fromJson(
        await _api.postJson(
          '/bookings',
          data: {
            'workerId': workerId,
            'categoryId': categoryId,
            'areaId': areaId,
            'address': address,
            'description': description,
            'requestedAt': requestedAt.toUtc().toIso8601String(),
          },
        ),
      );

  Future<BookingDetail> accept(String id) async =>
      BookingDetail.fromJson(await _api.postJson('/bookings/$id/accept'));

  Future<BookingDetail> reject(String id, String reason) async =>
      BookingDetail.fromJson(
        await _api.postJson('/bookings/$id/reject', data: {'reason': reason}),
      );

  /// السبب اختياري للعميل قبل القبول، ومطلوب بعده (السيرفر هو اللي بيحكم).
  Future<BookingDetail> cancel(String id, {String? reason}) async =>
      BookingDetail.fromJson(
        await _api.postJson('/bookings/$id/cancel', data: {'reason': reason}),
      );

  Future<BookingDetail> start(String id) async =>
      BookingDetail.fromJson(await _api.postJson('/bookings/$id/start'));

  Future<BookingDetail> complete(String id) async =>
      BookingDetail.fromJson(await _api.postJson('/bookings/$id/complete'));

  Future<void> report(String id, String message) =>
      _api.postNoContent('/bookings/$id/report', data: {'message': message});

  // ------------------------------------------------------------ صور المشكلة

  /// بيرفع صورة واحدة على طلب لسه قيد الانتظار (3 كحد أقصى، JPG أو PNG، لحد 5 ميجا).
  Future<BookingPhoto> uploadPhoto({
    required String bookingId,
    required String name,
    required Uint8List bytes,
  }) async =>
      BookingPhoto.fromJson(
        await _api.postMultipart(
          '/bookings/$bookingId/photos',
          () => FormData.fromMap({
            'file': MultipartFile.fromBytes(bytes, filename: name),
          }),
        ),
      );

  Future<Uint8List> getPhotoBytes(String bookingId, String photoId) =>
      _api.getBytes('/bookings/$bookingId/photos/$photoId');
}

final bookingRepositoryProvider = Provider<BookingRepository>(
  (ref) => BookingRepository(ref.watch(apiClientProvider)),
);
