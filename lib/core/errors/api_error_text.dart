import '../../l10n/app_localizations.dart';
import '../network/api_exception.dart';

/// النص العام لخطأ من الـ API (مش خطأ حقل بعينه). الشاشات بتزوّد عليه حالاتها الخاصة.
String apiErrorText(AppLocalizations l10n, ApiException e) => switch (e.code) {
      ApiCodes.networkError || ApiCodes.timeout => l10n.errNetwork,
      ApiCodes.invalidCredentials => l10n.errInvalidCredentials,
      ApiCodes.accountDisabled => l10n.errAccountDisabled,
      ApiCodes.emailSendFailed => l10n.errEmailSendFailed,
      ApiCodes.tooManyRequests => l10n.errTooManyRequests,
      _ => l10n.errUnexpected,
    };