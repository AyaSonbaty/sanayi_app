// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'Sanayi';

  @override
  String get splashTagline => 'Damietta\'s craftsmen, all in one place';

  @override
  String get languageTitle => 'Choose language';

  @override
  String get languageSubtitle =>
      'Arabic is the default language. You can change it later in Settings.';

  @override
  String get languageArabicSub => 'Default language';

  @override
  String get languageEnglishSub => 'Secondary language';

  @override
  String get continueButton => 'Continue';

  @override
  String get welcomeHeadline =>
      'A verified craftsman for every job in Damietta';

  @override
  String get welcomeBody =>
      'Request a service and track your booking in one place, with craftsmen we have reviewed.';

  @override
  String get createAccount => 'Create account';

  @override
  String get haveAccount => 'I already have an account';

  @override
  String get categoryPlumbing => 'Plumbing';

  @override
  String get categoryElectrical => 'Electrical';

  @override
  String get categoryCarpentry => 'Carpentry';

  @override
  String get categoryPainting => 'Painting';

  @override
  String get passwordRuleLength => 'At least 8 characters';

  @override
  String get passwordRuleLetter => 'At least one letter';

  @override
  String get passwordRuleDigit => 'At least one number';

  @override
  String get accountTypeCustomer => 'Customer';

  @override
  String get accountTypeWorker => 'Craftsman';

  @override
  String get showPassword => 'Show password';

  @override
  String get hidePassword => 'Hide password';

  @override
  String get retry => 'Try again';

  @override
  String get sending => 'Sending';

  @override
  String get createAccountButton => 'Create account';

  @override
  String get verifyEmailTitle => 'Verify email';

  @override
  String get accountTypeLabel => 'Account type';

  @override
  String get fullNameLabel => 'Full name';

  @override
  String get fullNameHint => 'e.g. Ahmed Hassan';

  @override
  String get fullNameHelper => 'The name shown on your profile';

  @override
  String get emailLabel => 'Email';

  @override
  String get emailHint => 'name@example.com';

  @override
  String get emailHelperRegister =>
      'We will send a verification code to this email';

  @override
  String get phoneLabel => 'Phone number';

  @override
  String get phoneHint => '01001234567';

  @override
  String get phoneHelper => 'An Egyptian number of 11 digits';

  @override
  String get passwordLabel => 'Password';

  @override
  String get passwordHelperStrong => 'Choose a strong password';

  @override
  String get termsLabel =>
      'I agree to the Terms, Conditions and Privacy Policy';

  @override
  String get errNameRequired => 'Name is required.';

  @override
  String get errNameTooLong => 'Name is too long.';

  @override
  String get errEmailRequired => 'Email is required.';

  @override
  String get errEmailInvalid => 'The email format is not valid.';

  @override
  String get errEmailTaken => 'This email is already registered.';

  @override
  String get errPhoneInvalid => 'Phone number must be 11 digits.';

  @override
  String get errPasswordWeak => 'Password does not meet the requirements.';

  @override
  String get errTermsRequired => 'You must accept the terms to continue.';

  @override
  String get errNetwork => 'No internet connection.';

  @override
  String get errUnexpected =>
      'Something went wrong. Please try again in a moment.';

  @override
  String get errEmailSendFailed =>
      'We could not send the email. Please try again in a moment.';

  @override
  String get verifyHeading => 'Enter the verification code';

  @override
  String get verifyBody => 'We sent a 6-digit code to';

  @override
  String get verifyButton => 'Verify';

  @override
  String get resendCode => 'Resend code';

  @override
  String get sendNewCode => 'Send a new code';

  @override
  String get changeEmail => 'Change email';

  @override
  String get codeSentInfo => 'We sent a code to your email.';

  @override
  String get errOtpExpired =>
      'The code has expired. You can request a new one.';

  @override
  String get errOtpTooMany =>
      'You have used all your attempts. You can request a new code.';

  @override
  String resendCountdown(String time) {
    return 'You can resend the code in $time';
  }

  @override
  String errOtpInvalid(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count attempts left.',
      one: '1 attempt left.',
    );
    return 'That code is incorrect. $_temp0';
  }

  @override
  String get loginTitle => 'Sign in';

  @override
  String get loginHeading => 'Welcome back';

  @override
  String get loginSubtitle =>
      'Sign in to reach your bookings and notifications.';

  @override
  String get loginButton => 'Sign in';

  @override
  String get signingIn => 'Signing in';

  @override
  String get forgotPasswordLink => 'Forgot password?';

  @override
  String get createNewAccount => 'Create a new account';

  @override
  String get errPasswordRequired => 'Password is required.';

  @override
  String get errInvalidCredentials => 'The email or password is incorrect.';

  @override
  String get errAccountDisabled => 'This account is currently suspended.';

  @override
  String get forgotTitle => 'Forgot password';

  @override
  String get forgotHeading => 'Forgot your password?';

  @override
  String get forgotBody => 'Enter the registered email to send a reset code.';

  @override
  String get sendCodeButton => 'Send code';

  @override
  String get backToLogin => 'Back to sign in';

  @override
  String get forgotSentInfo =>
      'If the email is registered with us, you will receive a reset code within minutes.';

  @override
  String get resetTitle => 'Reset password';

  @override
  String get resetHeading => 'New password';

  @override
  String get resetBody =>
      'Enter the code sent to your email, then choose a new password.';

  @override
  String get codeLabel => 'Verification code';

  @override
  String get codeHint => '000000';

  @override
  String get codeHelper => '6 digits';

  @override
  String get newPasswordLabel => 'New password';

  @override
  String get confirmPasswordLabel => 'Confirm password';

  @override
  String get confirmPasswordHelper => 'Re-enter the same password';

  @override
  String get savePasswordButton => 'Save password';

  @override
  String get errCodeInvalid => 'The code is incorrect.';

  @override
  String get errPasswordMismatch => 'The passwords do not match.';

  @override
  String get resetSuccessTitle => 'Password changed';

  @override
  String get resetSuccessBody => 'You can now sign in with your new password.';

  @override
  String get logoutButton => 'Sign out';
}
