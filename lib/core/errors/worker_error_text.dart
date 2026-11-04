import '../../l10n/app_localizations.dart';
import '../network/api_exception.dart';
import 'api_error_text.dart';

/// أكواد أخطاء المرحلة 2 (نفس نصوص الـ API بالظبط). ما عدلناش على ApiCodes الموجودة.
abstract final class WorkerCodes {
  static const profileLocked = 'profile_locked';
  static const fileTooLarge = 'file_too_large';
  static const fileTypeInvalid = 'file_type_invalid';
  static const verificationIncomplete = 'verification_incomplete';
  static const verificationInvalidState = 'verification_invalid_state';
  static const notFound = 'not_found';
  static const forbidden = 'forbidden';
  static const invalidCredentials = 'invalid_credentials';
}

/// نص الخطأ للمستخدم. الأكواد اللي مش بتاعتنا بتروح لـ [apiErrorText] الموجودة.
String workerErrorText(AppLocalizations l10n, ApiException e) {
  // Kestrel بيرفض الملف الكبير بـ 413 من غير جسم JSON.
  if (e.statusCode == 413) return l10n.wkErrFileTooLarge;

  switch (e.code) {
    case WorkerCodes.fileTooLarge:
      return l10n.wkErrFileTooLarge;
    case WorkerCodes.fileTypeInvalid:
      return l10n.wkErrFileType;
    case WorkerCodes.profileLocked:
      return l10n.wkErrLocked;
    case WorkerCodes.verificationIncomplete:
      return l10n.wkErrIncomplete;
    case WorkerCodes.verificationInvalidState:
      return l10n.wkErrInvalidState;
    case WorkerCodes.notFound:
      return l10n.wkErrNotFound;
  }

  if (e.statusCode == 404) return l10n.wkErrNotFound;
  return apiErrorText(l10n, e);
}
