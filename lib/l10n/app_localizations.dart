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

  /// No description provided for @wkRetry.
  ///
  /// In ar, this message translates to:
  /// **'إعادة المحاولة'**
  String get wkRetry;

  /// No description provided for @wkOffline.
  ///
  /// In ar, this message translates to:
  /// **'لا يوجد اتصال بالإنترنت. يرجى التحقق من الاتصال والمحاولة مرة أخرى.'**
  String get wkOffline;

  /// No description provided for @wkErrFileTooLarge.
  ///
  /// In ar, this message translates to:
  /// **'حجم الملف يتجاوز 5 ميجابايت. يلزم ملف أصغر.'**
  String get wkErrFileTooLarge;

  /// No description provided for @wkErrFileType.
  ///
  /// In ar, this message translates to:
  /// **'الملف غير صالح. الصيغ المسموحة: JPG أو PNG أو PDF.'**
  String get wkErrFileType;

  /// No description provided for @wkErrLocked.
  ///
  /// In ar, this message translates to:
  /// **'الملف قيد المراجعة حاليًا ولا يمكن تعديله.'**
  String get wkErrLocked;

  /// No description provided for @wkErrIncomplete.
  ///
  /// In ar, this message translates to:
  /// **'بيانات الملف غير مكتملة. يرجى استكمالها قبل الإرسال.'**
  String get wkErrIncomplete;

  /// No description provided for @wkErrInvalidState.
  ///
  /// In ar, this message translates to:
  /// **'حالة الملف تغيّرت. يرجى تحديث الصفحة والمحاولة مرة أخرى.'**
  String get wkErrInvalidState;

  /// No description provided for @wkErrNotFound.
  ///
  /// In ar, this message translates to:
  /// **'العنصر المطلوب غير موجود.'**
  String get wkErrNotFound;

  /// No description provided for @relToday.
  ///
  /// In ar, this message translates to:
  /// **'اليوم'**
  String get relToday;

  /// No description provided for @relYesterday.
  ///
  /// In ar, this message translates to:
  /// **'أمس'**
  String get relYesterday;

  /// No description provided for @relTwoDays.
  ///
  /// In ar, this message translates to:
  /// **'قبل يومين'**
  String get relTwoDays;

  /// No description provided for @relFewDays.
  ///
  /// In ar, this message translates to:
  /// **'قبل {n} أيام'**
  String relFewDays(int n);

  /// No description provided for @relManyDays.
  ///
  /// In ar, this message translates to:
  /// **'قبل {n} يومًا'**
  String relManyDays(int n);

  /// No description provided for @wkNavDashboard.
  ///
  /// In ar, this message translates to:
  /// **'لوحة التحكم'**
  String get wkNavDashboard;

  /// No description provided for @wkNavRequests.
  ///
  /// In ar, this message translates to:
  /// **'الطلبات'**
  String get wkNavRequests;

  /// No description provided for @wkNavNotifications.
  ///
  /// In ar, this message translates to:
  /// **'الإشعارات'**
  String get wkNavNotifications;

  /// No description provided for @wkNavAccount.
  ///
  /// In ar, this message translates to:
  /// **'حسابي'**
  String get wkNavAccount;

  /// No description provided for @accRoleWorker.
  ///
  /// In ar, this message translates to:
  /// **'صنايعي'**
  String get accRoleWorker;

  /// No description provided for @accRoleAdmin.
  ///
  /// In ar, this message translates to:
  /// **'إدارة'**
  String get accRoleAdmin;

  /// No description provided for @accRoleCustomer.
  ///
  /// In ar, this message translates to:
  /// **'عميل'**
  String get accRoleCustomer;

  /// No description provided for @stubBody.
  ///
  /// In ar, this message translates to:
  /// **'هذه الشاشة تُبنى في مرحلة لاحقة من المشروع.'**
  String get stubBody;

  /// No description provided for @onbTitle.
  ///
  /// In ar, this message translates to:
  /// **'إنشاء ملف الصنايعي'**
  String get onbTitle;

  /// No description provided for @onbStepOf.
  ///
  /// In ar, this message translates to:
  /// **'الخطوة {n} من {total} · {title}'**
  String onbStepOf(int n, int total, String title);

  /// No description provided for @onbStep1Title.
  ///
  /// In ar, this message translates to:
  /// **'البيانات الأساسية'**
  String get onbStep1Title;

  /// No description provided for @onbStep2Title.
  ///
  /// In ar, this message translates to:
  /// **'التخصصات'**
  String get onbStep2Title;

  /// No description provided for @onbStep3Title.
  ///
  /// In ar, this message translates to:
  /// **'مناطق الخدمة'**
  String get onbStep3Title;

  /// No description provided for @onbStep4Title.
  ///
  /// In ar, this message translates to:
  /// **'وثائق التوثيق'**
  String get onbStep4Title;

  /// No description provided for @onbStep5Title.
  ///
  /// In ar, this message translates to:
  /// **'المراجعة والإرسال'**
  String get onbStep5Title;

  /// No description provided for @onbPrev.
  ///
  /// In ar, this message translates to:
  /// **'السابق'**
  String get onbPrev;

  /// No description provided for @onbNext.
  ///
  /// In ar, this message translates to:
  /// **'التالي'**
  String get onbNext;

  /// No description provided for @onbStep1Subtitle.
  ///
  /// In ar, this message translates to:
  /// **'هذه البيانات تظهر للعملاء في صفحتك.'**
  String get onbStep1Subtitle;

  /// No description provided for @onbAddPhoto.
  ///
  /// In ar, this message translates to:
  /// **'إضافة صورة شخصية'**
  String get onbAddPhoto;

  /// No description provided for @onbNameLabel.
  ///
  /// In ar, this message translates to:
  /// **'الاسم الظاهر'**
  String get onbNameLabel;

  /// No description provided for @onbNameHint.
  ///
  /// In ar, this message translates to:
  /// **'مثال: محمود الشيمي'**
  String get onbNameHint;

  /// No description provided for @onbNameHelper.
  ///
  /// In ar, this message translates to:
  /// **'يظهر للعملاء في بطاقتك'**
  String get onbNameHelper;

  /// No description provided for @onbBioLabel.
  ///
  /// In ar, this message translates to:
  /// **'نبذة مختصرة'**
  String get onbBioLabel;

  /// No description provided for @onbBioHint.
  ///
  /// In ar, this message translates to:
  /// **'جملة أو جملتان عن الخبرة'**
  String get onbBioHint;

  /// No description provided for @onbBioHelper.
  ///
  /// In ar, this message translates to:
  /// **'اختياري: جملة أو جملتان عن الخبرة'**
  String get onbBioHelper;

  /// No description provided for @onbYearsLabel.
  ///
  /// In ar, this message translates to:
  /// **'سنوات الخبرة'**
  String get onbYearsLabel;

  /// No description provided for @onbYearsHelper.
  ///
  /// In ar, this message translates to:
  /// **'تظهر في ملفك للعملاء'**
  String get onbYearsHelper;

  /// No description provided for @onbYearsZero.
  ///
  /// In ar, this message translates to:
  /// **'أقل من سنة'**
  String get onbYearsZero;

  /// No description provided for @onbYearsOne.
  ///
  /// In ar, this message translates to:
  /// **'سنة'**
  String get onbYearsOne;

  /// No description provided for @onbYearsTwo.
  ///
  /// In ar, this message translates to:
  /// **'سنتان'**
  String get onbYearsTwo;

  /// No description provided for @onbYearsFew.
  ///
  /// In ar, this message translates to:
  /// **'{n} سنوات'**
  String onbYearsFew(int n);

  /// No description provided for @onbYearsMany.
  ///
  /// In ar, this message translates to:
  /// **'{n} سنة'**
  String onbYearsMany(int n);

  /// No description provided for @onbPhoneLabel.
  ///
  /// In ar, this message translates to:
  /// **'رقم الهاتف'**
  String get onbPhoneLabel;

  /// No description provided for @onbPhoneHelper.
  ///
  /// In ar, this message translates to:
  /// **'يظهر للعميل بعد قبول الطلب فقط'**
  String get onbPhoneHelper;

  /// No description provided for @onbPriceLabel.
  ///
  /// In ar, this message translates to:
  /// **'السعر يبدأ من (ج.م)'**
  String get onbPriceLabel;

  /// No description provided for @onbPriceHelper.
  ///
  /// In ar, this message translates to:
  /// **'السعر المعروض «يبدأ من» وقد يختلف بعد المعاينة'**
  String get onbPriceHelper;

  /// No description provided for @onbErrFixFields.
  ///
  /// In ar, this message translates to:
  /// **'يلزم استكمال الحقول الموضحة قبل المتابعة.'**
  String get onbErrFixFields;

  /// No description provided for @onbErrNameRequired.
  ///
  /// In ar, this message translates to:
  /// **'الاسم مطلوب'**
  String get onbErrNameRequired;

  /// No description provided for @onbErrNameLong.
  ///
  /// In ar, this message translates to:
  /// **'الاسم يجب ألا يزيد على 100 حرف'**
  String get onbErrNameLong;

  /// No description provided for @onbErrPhone.
  ///
  /// In ar, this message translates to:
  /// **'رقم الهاتف يجب أن يكون 11 رقمًا'**
  String get onbErrPhone;

  /// No description provided for @onbErrPrice.
  ///
  /// In ar, this message translates to:
  /// **'يلزم إدخال سعر أكبر من 0'**
  String get onbErrPrice;

  /// No description provided for @onbErrPriceMax.
  ///
  /// In ar, this message translates to:
  /// **'السعر يجب ألا يزيد على 100000 ج.م'**
  String get onbErrPriceMax;

  /// No description provided for @onbCategoriesBody.
  ///
  /// In ar, this message translates to:
  /// **'يمكن اختيار أكثر من تخصص. تظهر في ملفك وفي نتائج البحث.'**
  String get onbCategoriesBody;

  /// No description provided for @onbCategoriesCounter.
  ///
  /// In ar, this message translates to:
  /// **'تم اختيار {n} من {total}'**
  String onbCategoriesCounter(int n, int total);

  /// No description provided for @onbCategoriesError.
  ///
  /// In ar, this message translates to:
  /// **'يلزم اختيار تخصص واحد على الأقل للمتابعة.'**
  String get onbCategoriesError;

  /// No description provided for @onbAreasBody.
  ///
  /// In ar, this message translates to:
  /// **'اختيار المناطق التي يمكن الوصول إليها لتنفيذ الطلبات.'**
  String get onbAreasBody;

  /// No description provided for @onbAreasNone.
  ///
  /// In ar, this message translates to:
  /// **'لم يتم اختيار أي منطقة'**
  String get onbAreasNone;

  /// No description provided for @onbAreasOne.
  ///
  /// In ar, this message translates to:
  /// **'تم اختيار منطقة واحدة'**
  String get onbAreasOne;

  /// No description provided for @onbAreasTwo.
  ///
  /// In ar, this message translates to:
  /// **'تم اختيار منطقتين'**
  String get onbAreasTwo;

  /// No description provided for @onbAreasFew.
  ///
  /// In ar, this message translates to:
  /// **'تم اختيار {n} مناطق'**
  String onbAreasFew(int n);

  /// No description provided for @onbAreasMany.
  ///
  /// In ar, this message translates to:
  /// **'تم اختيار {n} منطقة'**
  String onbAreasMany(int n);

  /// No description provided for @onbAreasError.
  ///
  /// In ar, this message translates to:
  /// **'يلزم اختيار منطقة واحدة على الأقل.'**
  String get onbAreasError;

  /// No description provided for @onbDocsBody.
  ///
  /// In ar, this message translates to:
  /// **'رفع صورة واضحة من البطاقة الشخصية من الوجهين.'**
  String get onbDocsBody;

  /// No description provided for @onbDocsPrivacy.
  ///
  /// In ar, this message translates to:
  /// **'تُستخدم الوثائق للتحقق فقط ولا تظهر للعملاء.'**
  String get onbDocsPrivacy;

  /// No description provided for @onbDocsRequired.
  ///
  /// In ar, this message translates to:
  /// **'يلزم رفع وجهي البطاقة الشخصية للمتابعة.'**
  String get onbDocsRequired;

  /// No description provided for @onbReviewBody.
  ///
  /// In ar, this message translates to:
  /// **'مراجعة البيانات قبل الإرسال. يمكن التعديل من أي بطاقة.'**
  String get onbReviewBody;

  /// No description provided for @onbReviewBasic.
  ///
  /// In ar, this message translates to:
  /// **'البيانات الأساسية'**
  String get onbReviewBasic;

  /// No description provided for @onbReviewDocs.
  ///
  /// In ar, this message translates to:
  /// **'الوثائق'**
  String get onbReviewDocs;

  /// No description provided for @onbSummaryName.
  ///
  /// In ar, this message translates to:
  /// **'{name} · خبرة {years}'**
  String onbSummaryName(String name, String years);

  /// No description provided for @onbSummaryPrice.
  ///
  /// In ar, this message translates to:
  /// **'السعر يبدأ من {price} ج.م'**
  String onbSummaryPrice(int price);

  /// No description provided for @onbSummaryPhone.
  ///
  /// In ar, this message translates to:
  /// **'الهاتف: {phone}'**
  String onbSummaryPhone(String phone);

  /// No description provided for @onbEdit.
  ///
  /// In ar, this message translates to:
  /// **'تعديل'**
  String get onbEdit;

  /// No description provided for @onbReviewInfo.
  ///
  /// In ar, this message translates to:
  /// **'تتم مراجعة الملف قبل ظهوره للعملاء، وتصل النتيجة في الإشعارات.'**
  String get onbReviewInfo;

  /// No description provided for @onbConfirm.
  ///
  /// In ar, this message translates to:
  /// **'أؤكد أن البيانات والوثائق المرفوعة صحيحة'**
  String get onbConfirm;

  /// No description provided for @onbSubmit.
  ///
  /// In ar, this message translates to:
  /// **'إرسال للمراجعة'**
  String get onbSubmit;

  /// No description provided for @onbSubmitting.
  ///
  /// In ar, this message translates to:
  /// **'جارٍ الإرسال'**
  String get onbSubmitting;

  /// No description provided for @onbSubmitOffline.
  ///
  /// In ar, this message translates to:
  /// **'لا يوجد اتصال بالإنترنت، تعذّر إرسال الملف.'**
  String get onbSubmitOffline;

  /// No description provided for @dtIdFront.
  ///
  /// In ar, this message translates to:
  /// **'الوجه الأمامي للبطاقة الشخصية'**
  String get dtIdFront;

  /// No description provided for @dtIdBack.
  ///
  /// In ar, this message translates to:
  /// **'الوجه الخلفي للبطاقة الشخصية'**
  String get dtIdBack;

  /// No description provided for @dtProof.
  ///
  /// In ar, this message translates to:
  /// **'شهادة خبرة أو ما يثبت المهنة'**
  String get dtProof;

  /// No description provided for @dtIdFrontShort.
  ///
  /// In ar, this message translates to:
  /// **'البطاقة · الوجه الأمامي'**
  String get dtIdFrontShort;

  /// No description provided for @dtIdBackShort.
  ///
  /// In ar, this message translates to:
  /// **'البطاقة · الوجه الخلفي'**
  String get dtIdBackShort;

  /// No description provided for @dtProofShort.
  ///
  /// In ar, this message translates to:
  /// **'إثبات المهنة'**
  String get dtProofShort;

  /// No description provided for @docRequired.
  ///
  /// In ar, this message translates to:
  /// **'مطلوب'**
  String get docRequired;

  /// No description provided for @docOptional.
  ///
  /// In ar, this message translates to:
  /// **'اختياري'**
  String get docOptional;

  /// No description provided for @docReupload.
  ///
  /// In ar, this message translates to:
  /// **'يلزم إعادة الرفع'**
  String get docReupload;

  /// No description provided for @docUpload.
  ///
  /// In ar, this message translates to:
  /// **'رفع الملف'**
  String get docUpload;

  /// No description provided for @docUploadHint.
  ///
  /// In ar, this message translates to:
  /// **'بحجم حتى 5 ميجابايت PDF أو PNG أو JPG'**
  String get docUploadHint;

  /// No description provided for @docUploading.
  ///
  /// In ar, this message translates to:
  /// **'جارٍ الرفع {percent}%'**
  String docUploading(int percent);

  /// No description provided for @docCancel.
  ///
  /// In ar, this message translates to:
  /// **'إلغاء'**
  String get docCancel;

  /// No description provided for @docUploaded.
  ///
  /// In ar, this message translates to:
  /// **'تم الرفع'**
  String get docUploaded;

  /// No description provided for @docAccepted.
  ///
  /// In ar, this message translates to:
  /// **'مقبولة'**
  String get docAccepted;

  /// No description provided for @docPreview.
  ///
  /// In ar, this message translates to:
  /// **'معاينة'**
  String get docPreview;

  /// No description provided for @docReplace.
  ///
  /// In ar, this message translates to:
  /// **'استبدال'**
  String get docReplace;

  /// No description provided for @docDelete.
  ///
  /// In ar, this message translates to:
  /// **'حذف'**
  String get docDelete;

  /// No description provided for @docPickAnother.
  ///
  /// In ar, this message translates to:
  /// **'اختيار ملف آخر'**
  String get docPickAnother;

  /// No description provided for @docMbUnit.
  ///
  /// In ar, this message translates to:
  /// **'ميجابايت'**
  String get docMbUnit;

  /// No description provided for @docDragHint.
  ///
  /// In ar, this message translates to:
  /// **'اسحب لتحريك الوثيقة'**
  String get docDragHint;

  /// No description provided for @docZoomIn.
  ///
  /// In ar, this message translates to:
  /// **'تكبير'**
  String get docZoomIn;

  /// No description provided for @docZoomOut.
  ///
  /// In ar, this message translates to:
  /// **'تصغير'**
  String get docZoomOut;

  /// No description provided for @docFit.
  ///
  /// In ar, this message translates to:
  /// **'ملاءمة الشاشة'**
  String get docFit;

  /// No description provided for @docPdfTitle.
  ///
  /// In ar, this message translates to:
  /// **'ملفات PDF لا تُعرض هنا'**
  String get docPdfTitle;

  /// No description provided for @docPdfBody.
  ///
  /// In ar, this message translates to:
  /// **'معاينة ملفات PDF غير مدعومة في هذه النسخة. تُعرض الصور فقط.'**
  String get docPdfBody;

  /// No description provided for @docLoadFailedTitle.
  ///
  /// In ar, this message translates to:
  /// **'تعذّر تحميل الوثيقة'**
  String get docLoadFailedTitle;

  /// No description provided for @docLoadFailedBody.
  ///
  /// In ar, this message translates to:
  /// **'يرجى التحقق من الاتصال والمحاولة مرة أخرى.'**
  String get docLoadFailedBody;

  /// No description provided for @vsChipDraft.
  ///
  /// In ar, this message translates to:
  /// **'مسودة'**
  String get vsChipDraft;

  /// No description provided for @vsChipUnderReview.
  ///
  /// In ar, this message translates to:
  /// **'قيد المراجعة'**
  String get vsChipUnderReview;

  /// No description provided for @vsChipApproved.
  ///
  /// In ar, this message translates to:
  /// **'موثّق'**
  String get vsChipApproved;

  /// No description provided for @vsChipNeedsCorrection.
  ///
  /// In ar, this message translates to:
  /// **'يلزم تعديل'**
  String get vsChipNeedsCorrection;

  /// No description provided for @vsChipRejected.
  ///
  /// In ar, this message translates to:
  /// **'مرفوض'**
  String get vsChipRejected;

  /// No description provided for @vsTitle.
  ///
  /// In ar, this message translates to:
  /// **'حالة التوثيق'**
  String get vsTitle;

  /// No description provided for @vsUnderReviewTitle.
  ///
  /// In ar, this message translates to:
  /// **'الملف قيد المراجعة'**
  String get vsUnderReviewTitle;

  /// No description provided for @vsUnderReviewBody.
  ///
  /// In ar, this message translates to:
  /// **'تراجع الإدارة البيانات والوثائق قبل ظهور الملف للعملاء. تصل النتيجة في الإشعارات، ويبدأ استقبال الطلبات بعد التوثيق.'**
  String get vsUnderReviewBody;

  /// No description provided for @vsApprovedTitle.
  ///
  /// In ar, this message translates to:
  /// **'تم توثيق الملف'**
  String get vsApprovedTitle;

  /// No description provided for @vsApprovedBody.
  ///
  /// In ar, this message translates to:
  /// **'أصبح الملف ظاهرًا للعملاء مع شارة «صنايعي موثّق». يمكن الآن استقبال الطلبات.'**
  String get vsApprovedBody;

  /// No description provided for @vsCorrectionTitle.
  ///
  /// In ar, this message translates to:
  /// **'يلزم تعديل بعض الوثائق'**
  String get vsCorrectionTitle;

  /// No description provided for @vsCorrectionBody.
  ///
  /// In ar, this message translates to:
  /// **'راجعت الإدارة الملف ويلزم تعديل بسيط قبل التوثيق. التعديل المطلوب موضح أدناه.'**
  String get vsCorrectionBody;

  /// No description provided for @vsRejectedTitle.
  ///
  /// In ar, this message translates to:
  /// **'لم يتم توثيق الملف'**
  String get vsRejectedTitle;

  /// No description provided for @vsRejectedBody.
  ///
  /// In ar, this message translates to:
  /// **'تعذّر توثيق الملف هذه المرة، والسبب موضح أدناه. يمكن تقديم طلب جديد بعد معالجة السبب.'**
  String get vsRejectedBody;

  /// No description provided for @vsSubmittedAt.
  ///
  /// In ar, this message translates to:
  /// **'تاريخ الإرسال'**
  String get vsSubmittedAt;

  /// No description provided for @vsLastUpdate.
  ///
  /// In ar, this message translates to:
  /// **'آخر تحديث'**
  String get vsLastUpdate;

  /// No description provided for @vsDocuments.
  ///
  /// In ar, this message translates to:
  /// **'الوثائق'**
  String get vsDocuments;

  /// No description provided for @vsDocsIds.
  ///
  /// In ar, this message translates to:
  /// **'البطاقة الشخصية · الوجهان'**
  String get vsDocsIds;

  /// No description provided for @vsDocsIdsProof.
  ///
  /// In ar, this message translates to:
  /// **'البطاقة الشخصية · الوجهان · شهادة خبرة'**
  String get vsDocsIdsProof;

  /// No description provided for @vsReceived.
  ///
  /// In ar, this message translates to:
  /// **'تم الاستلام'**
  String get vsReceived;

  /// No description provided for @vsAdminNotes.
  ///
  /// In ar, this message translates to:
  /// **'ملاحظات الإدارة'**
  String get vsAdminNotes;

  /// No description provided for @vsRejectionReason.
  ///
  /// In ar, this message translates to:
  /// **'سبب الرفض'**
  String get vsRejectionReason;

  /// No description provided for @vsEditDocs.
  ///
  /// In ar, this message translates to:
  /// **'تعديل الوثائق'**
  String get vsEditDocs;

  /// No description provided for @vsNewRequest.
  ///
  /// In ar, this message translates to:
  /// **'تقديم طلب جديد'**
  String get vsNewRequest;

  /// No description provided for @vsGoToDashboard.
  ///
  /// In ar, this message translates to:
  /// **'الذهاب إلى لوحة التحكم'**
  String get vsGoToDashboard;

  /// No description provided for @vsBackToDashboard.
  ///
  /// In ar, this message translates to:
  /// **'العودة إلى لوحة التحكم'**
  String get vsBackToDashboard;

  /// No description provided for @rsTitle.
  ///
  /// In ar, this message translates to:
  /// **'تعديل الوثائق'**
  String get rsTitle;

  /// No description provided for @rsAcceptedInfo.
  ///
  /// In ar, this message translates to:
  /// **'الوثائق المقبولة لا تحتاج إلى إعادة رفع.'**
  String get rsAcceptedInfo;

  /// No description provided for @rsSubmit.
  ///
  /// In ar, this message translates to:
  /// **'إعادة الإرسال للمراجعة'**
  String get rsSubmit;

  /// No description provided for @wdGreeting.
  ///
  /// In ar, this message translates to:
  /// **'مرحبًا، {name}'**
  String wdGreeting(String name);

  /// No description provided for @wdVerifiedBadge.
  ///
  /// In ar, this message translates to:
  /// **'صنايعي موثّق'**
  String get wdVerifiedBadge;

  /// No description provided for @wdNewRequests.
  ///
  /// In ar, this message translates to:
  /// **'طلبات جديدة'**
  String get wdNewRequests;

  /// No description provided for @wdAcceptedRequests.
  ///
  /// In ar, this message translates to:
  /// **'طلبات مقبولة'**
  String get wdAcceptedRequests;

  /// No description provided for @wdInProgressRequests.
  ///
  /// In ar, this message translates to:
  /// **'قيد التنفيذ'**
  String get wdInProgressRequests;

  /// No description provided for @wdCompletedRequests.
  ///
  /// In ar, this message translates to:
  /// **'مكتملة'**
  String get wdCompletedRequests;

  /// No description provided for @wdLimitedBody.
  ///
  /// In ar, this message translates to:
  /// **'استقبال الطلبات يبدأ بعد توثيق الملف. يمكن الاطلاع على لوحة التحكم.'**
  String get wdLimitedBody;

  /// No description provided for @wdEmptyTitle.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد طلبات حاليًا'**
  String get wdEmptyTitle;

  /// No description provided for @wdEmptyBody.
  ///
  /// In ar, this message translates to:
  /// **'تظهر طلبات العملاء الجديدة هنا بعد توثيق الملف.'**
  String get wdEmptyBody;

  /// No description provided for @wdEmptyBodyApproved.
  ///
  /// In ar, this message translates to:
  /// **'تظهر طلبات العملاء الجديدة هنا فور وصولها.'**
  String get wdEmptyBodyApproved;

  /// No description provided for @wdViewStatus.
  ///
  /// In ar, this message translates to:
  /// **'عرض حالة التوثيق'**
  String get wdViewStatus;

  /// No description provided for @adLoginTitle.
  ///
  /// In ar, this message translates to:
  /// **'دخول الإدارة'**
  String get adLoginTitle;

  /// No description provided for @adLoginBody.
  ///
  /// In ar, this message translates to:
  /// **'هذه الصفحة مخصصة لفريق إدارة صنايعي.'**
  String get adLoginBody;

  /// No description provided for @adLoginEmailLabel.
  ///
  /// In ar, this message translates to:
  /// **'البريد الإلكتروني'**
  String get adLoginEmailLabel;

  /// No description provided for @adLoginEmailHelper.
  ///
  /// In ar, this message translates to:
  /// **'البريد المسجل لدى الإدارة'**
  String get adLoginEmailHelper;

  /// No description provided for @adLoginPasswordLabel.
  ///
  /// In ar, this message translates to:
  /// **'كلمة المرور'**
  String get adLoginPasswordLabel;

  /// No description provided for @adLoginPasswordHelper.
  ///
  /// In ar, this message translates to:
  /// **'كلمة المرور حساسة لحالة الأحرف'**
  String get adLoginPasswordHelper;

  /// No description provided for @adLoginButton.
  ///
  /// In ar, this message translates to:
  /// **'دخول'**
  String get adLoginButton;

  /// No description provided for @adLoginFooter.
  ///
  /// In ar, this message translates to:
  /// **'للاستخدام الداخلي فقط. لا يوجد إنشاء حساب للإدارة.'**
  String get adLoginFooter;

  /// No description provided for @adLoginEmailError.
  ///
  /// In ar, this message translates to:
  /// **'يلزم إدخال بريد إلكتروني صحيح'**
  String get adLoginEmailError;

  /// No description provided for @adLoginPasswordError.
  ///
  /// In ar, this message translates to:
  /// **'كلمة المرور مطلوبة'**
  String get adLoginPasswordError;

  /// No description provided for @adLoginInvalid.
  ///
  /// In ar, this message translates to:
  /// **'البريد الإلكتروني أو كلمة المرور غير صحيحة.'**
  String get adLoginInvalid;

  /// No description provided for @adShowPassword.
  ///
  /// In ar, this message translates to:
  /// **'إظهار كلمة المرور'**
  String get adShowPassword;

  /// No description provided for @adHidePassword.
  ///
  /// In ar, this message translates to:
  /// **'إخفاء كلمة المرور'**
  String get adHidePassword;

  /// No description provided for @adNavVerification.
  ///
  /// In ar, this message translates to:
  /// **'التوثيق'**
  String get adNavVerification;

  /// No description provided for @adNavCategories.
  ///
  /// In ar, this message translates to:
  /// **'التصنيفات'**
  String get adNavCategories;

  /// No description provided for @adDashboardTitle.
  ///
  /// In ar, this message translates to:
  /// **'لوحة الإدارة'**
  String get adDashboardTitle;

  /// No description provided for @adStatPending.
  ///
  /// In ar, this message translates to:
  /// **'طلبات توثيق جديدة'**
  String get adStatPending;

  /// No description provided for @adStatApproved.
  ///
  /// In ar, this message translates to:
  /// **'صنايعية موثّقون'**
  String get adStatApproved;

  /// No description provided for @adStatCategories.
  ///
  /// In ar, this message translates to:
  /// **'تصنيفات نشطة'**
  String get adStatCategories;

  /// No description provided for @adStatBookings.
  ///
  /// In ar, this message translates to:
  /// **'حجوزات هذا الشهر'**
  String get adStatBookings;

  /// No description provided for @adAwaitingReview.
  ///
  /// In ar, this message translates to:
  /// **'بانتظار المراجعة'**
  String get adAwaitingReview;

  /// No description provided for @adViewAll.
  ///
  /// In ar, this message translates to:
  /// **'عرض الكل'**
  String get adViewAll;

  /// No description provided for @adEmptyTitle.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد طلبات توثيق'**
  String get adEmptyTitle;

  /// No description provided for @adEmptyBody.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد ملفات بانتظار المراجعة الآن. تظهر الطلبات الجديدة هنا فور إرسالها.'**
  String get adEmptyBody;

  /// No description provided for @adRefreshList.
  ///
  /// In ar, this message translates to:
  /// **'تحديث القائمة'**
  String get adRefreshList;

  /// No description provided for @adManageCategories.
  ///
  /// In ar, this message translates to:
  /// **'إدارة التصنيفات · {n} تصنيفات'**
  String adManageCategories(int n);

  /// No description provided for @adQueueEmptyTitle.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد ملفات بانتظار المراجعة'**
  String get adQueueEmptyTitle;

  /// No description provided for @adQueueEmptyBody.
  ///
  /// In ar, this message translates to:
  /// **'تظهر الملفات الجديدة هنا فور إرسالها من الصنايعية.'**
  String get adQueueEmptyBody;

  /// No description provided for @adQueueEmptyOther.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد ملفات في هذه القائمة'**
  String get adQueueEmptyOther;

  /// No description provided for @adSearchHint.
  ///
  /// In ar, this message translates to:
  /// **'البحث باسم الصنايعي'**
  String get adSearchHint;

  /// No description provided for @adChipReviewed.
  ///
  /// In ar, this message translates to:
  /// **'تمت المراجعة'**
  String get adChipReviewed;

  /// No description provided for @adActionFailed.
  ///
  /// In ar, this message translates to:
  /// **'تعذّر تنفيذ الإجراء. يرجى التحقق من الاتصال والمحاولة مرة أخرى.'**
  String get adActionFailed;

  /// No description provided for @adWhenSubmitted.
  ///
  /// In ar, this message translates to:
  /// **'أرسل {when}'**
  String adWhenSubmitted(String when);

  /// No description provided for @adWhenCorrection.
  ///
  /// In ar, this message translates to:
  /// **'طلب التعديل {when}'**
  String adWhenCorrection(String when);

  /// No description provided for @adWhenApproved.
  ///
  /// In ar, this message translates to:
  /// **'تم التوثيق {when}'**
  String adWhenApproved(String when);

  /// No description provided for @adWhenRejected.
  ///
  /// In ar, this message translates to:
  /// **'تم الرفض {when}'**
  String adWhenRejected(String when);

  /// No description provided for @adReviewTitle.
  ///
  /// In ar, this message translates to:
  /// **'مراجعة الملف'**
  String get adReviewTitle;

  /// No description provided for @adBio.
  ///
  /// In ar, this message translates to:
  /// **'نبذة'**
  String get adBio;

  /// No description provided for @adDocsCount.
  ///
  /// In ar, this message translates to:
  /// **'{n} وثائق'**
  String adDocsCount(int n);

  /// No description provided for @adViewDoc.
  ///
  /// In ar, this message translates to:
  /// **'عرض'**
  String get adViewDoc;

  /// No description provided for @adDocPending.
  ///
  /// In ar, this message translates to:
  /// **'بانتظار المراجعة'**
  String get adDocPending;

  /// No description provided for @adApproveAction.
  ///
  /// In ar, this message translates to:
  /// **'توثيق الصنايعي'**
  String get adApproveAction;

  /// No description provided for @adCorrectionAction.
  ///
  /// In ar, this message translates to:
  /// **'طلب تعديل'**
  String get adCorrectionAction;

  /// No description provided for @adRejectAction.
  ///
  /// In ar, this message translates to:
  /// **'رفض الملف'**
  String get adRejectAction;

  /// No description provided for @adApproveTitle.
  ///
  /// In ar, this message translates to:
  /// **'توثيق الملف؟'**
  String get adApproveTitle;

  /// No description provided for @adApproveBody.
  ///
  /// In ar, this message translates to:
  /// **'سيظهر ملف {name} في نتائج البحث، وتصل إليه الطلبات الجديدة.'**
  String adApproveBody(String name);

  /// No description provided for @adApprove.
  ///
  /// In ar, this message translates to:
  /// **'توثيق'**
  String get adApprove;

  /// No description provided for @adApprovedViewOnly.
  ///
  /// In ar, this message translates to:
  /// **'تم توثيق هذا الملف في {date}. هذه الصفحة للعرض فقط.'**
  String adApprovedViewOnly(String date);

  /// No description provided for @adReviewedViewOnly.
  ///
  /// In ar, this message translates to:
  /// **'تمت مراجعة هذا الملف. هذه الصفحة للعرض فقط.'**
  String get adReviewedViewOnly;

  /// No description provided for @adBackToQueue.
  ///
  /// In ar, this message translates to:
  /// **'العودة إلى التوثيق'**
  String get adBackToQueue;

  /// No description provided for @adActionDone.
  ///
  /// In ar, this message translates to:
  /// **'تم تنفيذ الإجراء.'**
  String get adActionDone;

  /// No description provided for @adAlreadyDecided.
  ///
  /// In ar, this message translates to:
  /// **'تمت مراجعة هذا الملف بالفعل.'**
  String get adAlreadyDecided;

  /// No description provided for @adCancel.
  ///
  /// In ar, this message translates to:
  /// **'إلغاء'**
  String get adCancel;

  /// No description provided for @adCorrectionTitle.
  ///
  /// In ar, this message translates to:
  /// **'طلب تعديل الوثائق'**
  String get adCorrectionTitle;

  /// No description provided for @adCorrectionBody.
  ///
  /// In ar, this message translates to:
  /// **'تصل الملاحظة إلى الصنايعي ليعدّل الوثائق ويعيد الإرسال.'**
  String get adCorrectionBody;

  /// No description provided for @adCorrectionDocs.
  ///
  /// In ar, this message translates to:
  /// **'الوثائق المطلوب إعادة رفعها'**
  String get adCorrectionDocs;

  /// No description provided for @adCorrectionDocsError.
  ///
  /// In ar, this message translates to:
  /// **'يلزم اختيار وثيقة واحدة على الأقل.'**
  String get adCorrectionDocsError;

  /// No description provided for @adCorrectionNoteLabel.
  ///
  /// In ar, this message translates to:
  /// **'ما المطلوب تعديله؟'**
  String get adCorrectionNoteLabel;

  /// No description provided for @adCorrectionNoteHint.
  ///
  /// In ar, this message translates to:
  /// **'اكتب الملاحظة هنا'**
  String get adCorrectionNoteHint;

  /// No description provided for @adCorrectionNoteError.
  ///
  /// In ar, this message translates to:
  /// **'يلزم كتابة ملاحظة للصنايعي.'**
  String get adCorrectionNoteError;

  /// No description provided for @adCorrectionSend.
  ///
  /// In ar, this message translates to:
  /// **'إرسال الطلب'**
  String get adCorrectionSend;

  /// No description provided for @adRejectTitle.
  ///
  /// In ar, this message translates to:
  /// **'سبب رفض الملف'**
  String get adRejectTitle;

  /// No description provided for @adRejectBody.
  ///
  /// In ar, this message translates to:
  /// **'يصل السبب إلى الصنايعي ولا يمكن تغييره بعد الإرسال.'**
  String get adRejectBody;

  /// No description provided for @adRejectReason1.
  ///
  /// In ar, this message translates to:
  /// **'تعذّر مطابقة الاسم مع البطاقة الشخصية'**
  String get adRejectReason1;

  /// No description provided for @adRejectReason2.
  ///
  /// In ar, this message translates to:
  /// **'البطاقة الشخصية غير صالحة أو منتهية'**
  String get adRejectReason2;

  /// No description provided for @adRejectReason3.
  ///
  /// In ar, this message translates to:
  /// **'بيانات الملف غير صحيحة'**
  String get adRejectReason3;

  /// No description provided for @adRejectReasonOther.
  ///
  /// In ar, this message translates to:
  /// **'أخرى'**
  String get adRejectReasonOther;

  /// No description provided for @adRejectChoiceError.
  ///
  /// In ar, this message translates to:
  /// **'يلزم اختيار سبب للمتابعة.'**
  String get adRejectChoiceError;

  /// No description provided for @adRejectDetailsLabel.
  ///
  /// In ar, this message translates to:
  /// **'تفاصيل السبب'**
  String get adRejectDetailsLabel;

  /// No description provided for @adRejectDetailsHint.
  ///
  /// In ar, this message translates to:
  /// **'اكتب سبب الرفض هنا'**
  String get adRejectDetailsHint;

  /// No description provided for @adRejectDetailsError.
  ///
  /// In ar, this message translates to:
  /// **'يلزم كتابة سبب الرفض.'**
  String get adRejectDetailsError;

  /// No description provided for @adRejectConfirm.
  ///
  /// In ar, this message translates to:
  /// **'تأكيد الرفض'**
  String get adRejectConfirm;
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
