import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
  ];

  /// No description provided for @appName.
  ///
  /// In ar, this message translates to:
  /// **'صنايعي'**
  String get appName;

  /// No description provided for @splashTagline.
  ///
  /// In ar, this message translates to:
  /// **'الصنايعية في دمياط في مكان واحد'**
  String get splashTagline;

  /// No description provided for @languageTitle.
  ///
  /// In ar, this message translates to:
  /// **'اختيار اللغة'**
  String get languageTitle;

  /// No description provided for @languageSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'العربية هي اللغة الافتراضية، ويمكن تغييرها لاحقًا من الإعدادات.'**
  String get languageSubtitle;

  /// No description provided for @languageArabicSub.
  ///
  /// In ar, this message translates to:
  /// **'اللغة الافتراضية'**
  String get languageArabicSub;

  /// No description provided for @languageEnglishSub.
  ///
  /// In ar, this message translates to:
  /// **'الإنجليزية'**
  String get languageEnglishSub;

  /// No description provided for @continueButton.
  ///
  /// In ar, this message translates to:
  /// **'متابعة'**
  String get continueButton;

  /// No description provided for @welcomeHeadline.
  ///
  /// In ar, this message translates to:
  /// **'صنايعي موثّق لكل مهمة في دمياط'**
  String get welcomeHeadline;

  /// No description provided for @welcomeBody.
  ///
  /// In ar, this message translates to:
  /// **'طلب الخدمة ومتابعة حالة الحجز من مكان واحد، مع صنايعية تمت مراجعتهم.'**
  String get welcomeBody;

  /// No description provided for @createAccount.
  ///
  /// In ar, this message translates to:
  /// **'إنشاء حساب'**
  String get createAccount;

  /// No description provided for @haveAccount.
  ///
  /// In ar, this message translates to:
  /// **'لدي حساب بالفعل'**
  String get haveAccount;

  /// No description provided for @categoryPlumbing.
  ///
  /// In ar, this message translates to:
  /// **'سباكة'**
  String get categoryPlumbing;

  /// No description provided for @categoryElectrical.
  ///
  /// In ar, this message translates to:
  /// **'كهرباء'**
  String get categoryElectrical;

  /// No description provided for @categoryCarpentry.
  ///
  /// In ar, this message translates to:
  /// **'نجارة'**
  String get categoryCarpentry;

  /// No description provided for @categoryPainting.
  ///
  /// In ar, this message translates to:
  /// **'نقاشة'**
  String get categoryPainting;

  /// No description provided for @passwordRuleLength.
  ///
  /// In ar, this message translates to:
  /// **'8 أحرف على الأقل'**
  String get passwordRuleLength;

  /// No description provided for @passwordRuleLetter.
  ///
  /// In ar, this message translates to:
  /// **'حرف واحد على الأقل'**
  String get passwordRuleLetter;

  /// No description provided for @passwordRuleDigit.
  ///
  /// In ar, this message translates to:
  /// **'رقم واحد على الأقل'**
  String get passwordRuleDigit;

  /// No description provided for @accountTypeCustomer.
  ///
  /// In ar, this message translates to:
  /// **'عميل'**
  String get accountTypeCustomer;

  /// No description provided for @accountTypeWorker.
  ///
  /// In ar, this message translates to:
  /// **'صنايعي'**
  String get accountTypeWorker;

  /// No description provided for @showPassword.
  ///
  /// In ar, this message translates to:
  /// **'إظهار كلمة المرور'**
  String get showPassword;

  /// No description provided for @hidePassword.
  ///
  /// In ar, this message translates to:
  /// **'إخفاء كلمة المرور'**
  String get hidePassword;

  /// No description provided for @retry.
  ///
  /// In ar, this message translates to:
  /// **'إعادة المحاولة'**
  String get retry;

  /// No description provided for @sending.
  ///
  /// In ar, this message translates to:
  /// **'جارٍ الإرسال'**
  String get sending;

  /// No description provided for @createAccountButton.
  ///
  /// In ar, this message translates to:
  /// **'إنشاء الحساب'**
  String get createAccountButton;

  /// No description provided for @verifyEmailTitle.
  ///
  /// In ar, this message translates to:
  /// **'تأكيد البريد الإلكتروني'**
  String get verifyEmailTitle;

  /// No description provided for @accountTypeLabel.
  ///
  /// In ar, this message translates to:
  /// **'نوع الحساب'**
  String get accountTypeLabel;

  /// No description provided for @fullNameLabel.
  ///
  /// In ar, this message translates to:
  /// **'الاسم بالكامل'**
  String get fullNameLabel;

  /// No description provided for @fullNameHint.
  ///
  /// In ar, this message translates to:
  /// **'مثال: أحمد حسن'**
  String get fullNameHint;

  /// No description provided for @fullNameHelper.
  ///
  /// In ar, this message translates to:
  /// **'الاسم الظاهر في الملف الشخصي'**
  String get fullNameHelper;

  /// No description provided for @emailLabel.
  ///
  /// In ar, this message translates to:
  /// **'البريد الإلكتروني'**
  String get emailLabel;

  /// No description provided for @emailHint.
  ///
  /// In ar, this message translates to:
  /// **'name@example.com'**
  String get emailHint;

  /// No description provided for @emailHelperRegister.
  ///
  /// In ar, this message translates to:
  /// **'سنرسل رمز التأكيد إلى هذا البريد'**
  String get emailHelperRegister;

  /// No description provided for @phoneLabel.
  ///
  /// In ar, this message translates to:
  /// **'رقم الهاتف'**
  String get phoneLabel;

  /// No description provided for @phoneHint.
  ///
  /// In ar, this message translates to:
  /// **'01001234567'**
  String get phoneHint;

  /// No description provided for @phoneHelper.
  ///
  /// In ar, this message translates to:
  /// **'رقم مصري مكوّن من 11 رقمًا'**
  String get phoneHelper;

  /// No description provided for @passwordLabel.
  ///
  /// In ar, this message translates to:
  /// **'كلمة المرور'**
  String get passwordLabel;

  /// No description provided for @passwordHelperStrong.
  ///
  /// In ar, this message translates to:
  /// **'اختيار كلمة مرور قوية'**
  String get passwordHelperStrong;

  /// No description provided for @termsLabel.
  ///
  /// In ar, this message translates to:
  /// **'أوافق على الشروط والأحكام وسياسة الخصوصية'**
  String get termsLabel;

  /// No description provided for @errNameRequired.
  ///
  /// In ar, this message translates to:
  /// **'الاسم مطلوب.'**
  String get errNameRequired;

  /// No description provided for @errNameTooLong.
  ///
  /// In ar, this message translates to:
  /// **'الاسم طويل جدًا.'**
  String get errNameTooLong;

  /// No description provided for @errEmailRequired.
  ///
  /// In ar, this message translates to:
  /// **'البريد الإلكتروني مطلوب.'**
  String get errEmailRequired;

  /// No description provided for @errEmailInvalid.
  ///
  /// In ar, this message translates to:
  /// **'صيغة البريد الإلكتروني غير صحيحة.'**
  String get errEmailInvalid;

  /// No description provided for @errEmailTaken.
  ///
  /// In ar, this message translates to:
  /// **'هذا البريد الإلكتروني مسجّل بالفعل.'**
  String get errEmailTaken;

  /// No description provided for @errPhoneInvalid.
  ///
  /// In ar, this message translates to:
  /// **'رقم الهاتف يجب أن يتكون من 11 رقمًا.'**
  String get errPhoneInvalid;

  /// No description provided for @errPasswordWeak.
  ///
  /// In ar, this message translates to:
  /// **'كلمة المرور لا تستوفي الشروط.'**
  String get errPasswordWeak;

  /// No description provided for @errTermsRequired.
  ///
  /// In ar, this message translates to:
  /// **'الموافقة على الشروط مطلوبة للمتابعة.'**
  String get errTermsRequired;

  /// No description provided for @errNetwork.
  ///
  /// In ar, this message translates to:
  /// **'لا يوجد اتصال بالإنترنت.'**
  String get errNetwork;

  /// No description provided for @errUnexpected.
  ///
  /// In ar, this message translates to:
  /// **'حدث خطأ غير متوقع. يمكن المحاولة مرة أخرى بعد لحظات.'**
  String get errUnexpected;

  /// No description provided for @errEmailSendFailed.
  ///
  /// In ar, this message translates to:
  /// **'تعذّر إرسال البريد. يمكن المحاولة مرة أخرى بعد لحظات.'**
  String get errEmailSendFailed;

  /// No description provided for @verifyHeading.
  ///
  /// In ar, this message translates to:
  /// **'إدخال رمز التأكيد'**
  String get verifyHeading;

  /// No description provided for @verifyBody.
  ///
  /// In ar, this message translates to:
  /// **'أرسلنا رمزًا من 6 أرقام إلى'**
  String get verifyBody;

  /// No description provided for @verifyButton.
  ///
  /// In ar, this message translates to:
  /// **'تأكيد'**
  String get verifyButton;

  /// No description provided for @resendCode.
  ///
  /// In ar, this message translates to:
  /// **'إعادة إرسال الرمز'**
  String get resendCode;

  /// No description provided for @sendNewCode.
  ///
  /// In ar, this message translates to:
  /// **'إرسال رمز جديد'**
  String get sendNewCode;

  /// No description provided for @changeEmail.
  ///
  /// In ar, this message translates to:
  /// **'تغيير البريد الإلكتروني'**
  String get changeEmail;

  /// No description provided for @codeSentInfo.
  ///
  /// In ar, this message translates to:
  /// **'أرسلنا رمزًا إلى بريدك الإلكتروني.'**
  String get codeSentInfo;

  /// No description provided for @errOtpExpired.
  ///
  /// In ar, this message translates to:
  /// **'انتهت صلاحية الرمز. يمكن طلب رمز جديد.'**
  String get errOtpExpired;

  /// No description provided for @errOtpTooMany.
  ///
  /// In ar, this message translates to:
  /// **'استنفدت المحاولات المتاحة. يمكن طلب رمز جديد.'**
  String get errOtpTooMany;

  /// No description provided for @resendCountdown.
  ///
  /// In ar, this message translates to:
  /// **'يمكن إعادة إرسال الرمز بعد {time}'**
  String resendCountdown(String time);

  /// No description provided for @errOtpInvalid.
  ///
  /// In ar, this message translates to:
  /// **'الرمز غير صحيح. {count, plural, =1{تبقّت محاولة واحدة.} =2{تبقّت محاولتان.} other{تبقّت {count} محاولات.}}'**
  String errOtpInvalid(int count);

  /// No description provided for @loginTitle.
  ///
  /// In ar, this message translates to:
  /// **'تسجيل الدخول'**
  String get loginTitle;

  /// No description provided for @loginHeading.
  ///
  /// In ar, this message translates to:
  /// **'مرحبًا بعودتك'**
  String get loginHeading;

  /// No description provided for @loginSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'تسجيل الدخول للوصول إلى الحجوزات والإشعارات.'**
  String get loginSubtitle;

  /// No description provided for @loginButton.
  ///
  /// In ar, this message translates to:
  /// **'تسجيل الدخول'**
  String get loginButton;

  /// No description provided for @signingIn.
  ///
  /// In ar, this message translates to:
  /// **'جارٍ تسجيل الدخول'**
  String get signingIn;

  /// No description provided for @forgotPasswordLink.
  ///
  /// In ar, this message translates to:
  /// **'نسيت كلمة المرور؟'**
  String get forgotPasswordLink;

  /// No description provided for @createNewAccount.
  ///
  /// In ar, this message translates to:
  /// **'إنشاء حساب جديد'**
  String get createNewAccount;

  /// No description provided for @errPasswordRequired.
  ///
  /// In ar, this message translates to:
  /// **'كلمة المرور مطلوبة.'**
  String get errPasswordRequired;

  /// No description provided for @errInvalidCredentials.
  ///
  /// In ar, this message translates to:
  /// **'البريد الإلكتروني أو كلمة المرور غير صحيحة.'**
  String get errInvalidCredentials;

  /// No description provided for @errAccountDisabled.
  ///
  /// In ar, this message translates to:
  /// **'هذا الحساب موقوف حاليًا.'**
  String get errAccountDisabled;

  /// No description provided for @forgotTitle.
  ///
  /// In ar, this message translates to:
  /// **'نسيت كلمة المرور'**
  String get forgotTitle;

  /// No description provided for @forgotHeading.
  ///
  /// In ar, this message translates to:
  /// **'نسيت كلمة المرور؟'**
  String get forgotHeading;

  /// No description provided for @forgotBody.
  ///
  /// In ar, this message translates to:
  /// **'كتابة البريد الإلكتروني المسجّل لإرسال رمز إعادة التعيين.'**
  String get forgotBody;

  /// No description provided for @sendCodeButton.
  ///
  /// In ar, this message translates to:
  /// **'إرسال الرمز'**
  String get sendCodeButton;

  /// No description provided for @backToLogin.
  ///
  /// In ar, this message translates to:
  /// **'العودة إلى تسجيل الدخول'**
  String get backToLogin;

  /// No description provided for @forgotSentInfo.
  ///
  /// In ar, this message translates to:
  /// **'إذا كان البريد مسجّلًا لدينا فسيصلك رمز إعادة التعيين خلال دقائق.'**
  String get forgotSentInfo;

  /// No description provided for @resetTitle.
  ///
  /// In ar, this message translates to:
  /// **'إعادة التعيين'**
  String get resetTitle;

  /// No description provided for @resetHeading.
  ///
  /// In ar, this message translates to:
  /// **'كلمة مرور جديدة'**
  String get resetHeading;

  /// No description provided for @resetBody.
  ///
  /// In ar, this message translates to:
  /// **'إدخال الرمز المرسل إلى البريد الإلكتروني، ثم اختيار كلمة مرور جديدة.'**
  String get resetBody;

  /// No description provided for @codeLabel.
  ///
  /// In ar, this message translates to:
  /// **'رمز التحقق'**
  String get codeLabel;

  /// No description provided for @codeHint.
  ///
  /// In ar, this message translates to:
  /// **'000000'**
  String get codeHint;

  /// No description provided for @codeHelper.
  ///
  /// In ar, this message translates to:
  /// **'6 أرقام'**
  String get codeHelper;

  /// No description provided for @newPasswordLabel.
  ///
  /// In ar, this message translates to:
  /// **'كلمة المرور الجديدة'**
  String get newPasswordLabel;

  /// No description provided for @confirmPasswordLabel.
  ///
  /// In ar, this message translates to:
  /// **'تأكيد كلمة المرور'**
  String get confirmPasswordLabel;

  /// No description provided for @confirmPasswordHelper.
  ///
  /// In ar, this message translates to:
  /// **'إعادة كتابة كلمة المرور نفسها'**
  String get confirmPasswordHelper;

  /// No description provided for @savePasswordButton.
  ///
  /// In ar, this message translates to:
  /// **'حفظ كلمة المرور'**
  String get savePasswordButton;

  /// No description provided for @errCodeInvalid.
  ///
  /// In ar, this message translates to:
  /// **'الرمز غير صحيح.'**
  String get errCodeInvalid;

  /// No description provided for @errPasswordMismatch.
  ///
  /// In ar, this message translates to:
  /// **'كلمتا المرور غير متطابقتين.'**
  String get errPasswordMismatch;

  /// No description provided for @resetSuccessTitle.
  ///
  /// In ar, this message translates to:
  /// **'تم تغيير كلمة المرور'**
  String get resetSuccessTitle;

  /// No description provided for @resetSuccessBody.
  ///
  /// In ar, this message translates to:
  /// **'يمكن الآن تسجيل الدخول بكلمة المرور الجديدة.'**
  String get resetSuccessBody;

  /// No description provided for @logoutButton.
  ///
  /// In ar, this message translates to:
  /// **'تسجيل الخروج'**
  String get logoutButton;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
