import '../../l10n/app_localizations.dart';
import '../network/api_exception.dart';
import 'booking_error_text.dart';

/// أكواد أخطاء التقييم (نفس نصوص الـ API بالظبط).
abstract final class ReviewCodes {
  static const notAllowed = 'review_not_allowed';
  static const alreadyExists = 'review_already_exists';
  static const editExpired = 'review_edit_expired';
}

/// نص الخطأ للمستخدم. الباقي بيروح لـ [bookingErrorText] (وهو بيوصّله لباقي الأكواد).
String reviewErrorText(AppLocalizations l10n, ApiException e) {
  switch (e.code) {
    case ReviewCodes.notAllowed:
      return l10n.rvErrNotAllowed;
    case ReviewCodes.alreadyExists:
      return l10n.rvErrAlreadyExists;
    case ReviewCodes.editExpired:
      return l10n.rvErrEditExpired;
  }
  return bookingErrorText(l10n, e);
}
