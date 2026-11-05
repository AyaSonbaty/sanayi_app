import '../../l10n/app_localizations.dart';
import '../network/api_exception.dart';
import 'worker_error_text.dart';

/// أكواد أخطاء الحجز (نفس نصوص الـ API بالظبط).
abstract final class BookingCodes {
  static const workerNotAvailable = 'worker_not_available';
  static const invalidTransition = 'booking_invalid_transition';
}

/// نص الخطأ للمستخدم. اللي مش بتاعنا بيروح لـ [workerErrorText] (وهو بيوصّله لـ apiErrorText الأصلية).
String bookingErrorText(AppLocalizations l10n, ApiException e) {
  switch (e.code) {
    case BookingCodes.workerNotAvailable:
      return l10n.beWorkerNotAvailable;
    case BookingCodes.invalidTransition:
      return l10n.beInvalidTransition;
  }
  if (e.statusCode == 403) return l10n.beForbidden;
  return workerErrorText(l10n, e);
}
