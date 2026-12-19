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
  /// **'التخصص'**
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
  /// **'اختر التخصص الذي تعمل فيه. يظهر في ملفك وفي نتائج البحث.'**
  String get onbCategoriesBody;

  /// No description provided for @onbCategoriesError.
  ///
  /// In ar, this message translates to:
  /// **'يلزم اختيار تخصص للمتابعة.'**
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

  /// No description provided for @beWorkerNotAvailable.
  ///
  /// In ar, this message translates to:
  /// **'هذا الصنايعي غير متاح حاليًا.'**
  String get beWorkerNotAvailable;

  /// No description provided for @beInvalidTransition.
  ///
  /// In ar, this message translates to:
  /// **'تغيّرت حالة الحجز. تم تحديث الصفحة.'**
  String get beInvalidTransition;

  /// No description provided for @beForbidden.
  ///
  /// In ar, this message translates to:
  /// **'لا تملك صلاحية تنفيذ هذا الإجراء.'**
  String get beForbidden;

  /// No description provided for @bkListTitle.
  ///
  /// In ar, this message translates to:
  /// **'حجوزاتي'**
  String get bkListTitle;

  /// No description provided for @bkTabActive.
  ///
  /// In ar, this message translates to:
  /// **'نشطة'**
  String get bkTabActive;

  /// No description provided for @bkTabCompleted.
  ///
  /// In ar, this message translates to:
  /// **'مكتملة'**
  String get bkTabCompleted;

  /// No description provided for @bkTabClosed.
  ///
  /// In ar, this message translates to:
  /// **'ملغاة ومرفوضة'**
  String get bkTabClosed;

  /// No description provided for @bkEmptyTitle.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد حجوزات بعد'**
  String get bkEmptyTitle;

  /// No description provided for @bkEmptyBody.
  ///
  /// In ar, this message translates to:
  /// **'عندما تطلب خدمة من صنايعي ستظهر هنا مع حالتها.'**
  String get bkEmptyBody;

  /// No description provided for @bkExplore.
  ///
  /// In ar, this message translates to:
  /// **'استكشف الصنايعية'**
  String get bkExplore;

  /// No description provided for @bkViewDetails.
  ///
  /// In ar, this message translates to:
  /// **'عرض التفاصيل'**
  String get bkViewDetails;

  /// No description provided for @bkAreaPendingCustomer.
  ///
  /// In ar, this message translates to:
  /// **'{area} · العنوان الكامل يظهر بعد القبول'**
  String bkAreaPendingCustomer(String area);

  /// No description provided for @bkAreaPendingWorker.
  ///
  /// In ar, this message translates to:
  /// **'{area} · العنوان والهاتف يظهران بعد القبول'**
  String bkAreaPendingWorker(String area);

  /// No description provided for @bkAreaDetails.
  ///
  /// In ar, this message translates to:
  /// **'{area} · العنوان الكامل في التفاصيل'**
  String bkAreaDetails(String area);

  /// No description provided for @bkStatusPending.
  ///
  /// In ar, this message translates to:
  /// **'قيد الانتظار'**
  String get bkStatusPending;

  /// No description provided for @bkStatusAccepted.
  ///
  /// In ar, this message translates to:
  /// **'مقبول'**
  String get bkStatusAccepted;

  /// No description provided for @bkStatusInProgress.
  ///
  /// In ar, this message translates to:
  /// **'جارٍ التنفيذ'**
  String get bkStatusInProgress;

  /// No description provided for @bkStatusCompleted.
  ///
  /// In ar, this message translates to:
  /// **'مكتمل'**
  String get bkStatusCompleted;

  /// No description provided for @bkStatusRejected.
  ///
  /// In ar, this message translates to:
  /// **'مرفوض'**
  String get bkStatusRejected;

  /// No description provided for @bkStatusCancelled.
  ///
  /// In ar, this message translates to:
  /// **'ملغي'**
  String get bkStatusCancelled;

  /// No description provided for @bkDatePending.
  ///
  /// In ar, this message translates to:
  /// **'الموعد المطلوب (غير مؤكد)'**
  String get bkDatePending;

  /// No description provided for @bkDateConfirmed.
  ///
  /// In ar, this message translates to:
  /// **'الموعد المؤكد'**
  String get bkDateConfirmed;

  /// No description provided for @bkDateStarted.
  ///
  /// In ar, this message translates to:
  /// **'بدأ التنفيذ'**
  String get bkDateStarted;

  /// No description provided for @bkDateDone.
  ///
  /// In ar, this message translates to:
  /// **'تاريخ التنفيذ'**
  String get bkDateDone;

  /// No description provided for @bkDateRequested.
  ///
  /// In ar, this message translates to:
  /// **'الموعد المطلوب'**
  String get bkDateRequested;

  /// No description provided for @bkDetailTitleCustomer.
  ///
  /// In ar, this message translates to:
  /// **'تفاصيل الحجز'**
  String get bkDetailTitleCustomer;

  /// No description provided for @bkDetailTitleWorker.
  ///
  /// In ar, this message translates to:
  /// **'تفاصيل الطلب'**
  String get bkDetailTitleWorker;

  /// No description provided for @bkMsgPendingC.
  ///
  /// In ar, this message translates to:
  /// **'بانتظار رد الصنايعي. الموعد المطلوب غير مؤكد حتى يقبل الطلب.'**
  String get bkMsgPendingC;

  /// No description provided for @bkMsgAcceptedC.
  ///
  /// In ar, this message translates to:
  /// **'تم قبول طلبك. الموعد مؤكد، ورقم هاتف الصنايعي ظاهر أدناه.'**
  String get bkMsgAcceptedC;

  /// No description provided for @bkMsgInProgressC.
  ///
  /// In ar, this message translates to:
  /// **'بدأ التنفيذ. لا يمكن إلغاء الحجز الآن، ويمكن الإبلاغ عن مشكلة.'**
  String get bkMsgInProgressC;

  /// No description provided for @bkMsgCompletedC.
  ///
  /// In ar, this message translates to:
  /// **'اكتمل الحجز. يمكن تقييم الصنايعي مرة واحدة.'**
  String get bkMsgCompletedC;

  /// No description provided for @bkMsgRejectedC.
  ///
  /// In ar, this message translates to:
  /// **'رفض الصنايعي الطلب. هذه الصفحة للعرض فقط.'**
  String get bkMsgRejectedC;

  /// No description provided for @bkMsgCancelledC.
  ///
  /// In ar, this message translates to:
  /// **'أُلغي الحجز. هذه الصفحة للعرض فقط.'**
  String get bkMsgCancelledC;

  /// No description provided for @bkMsgPendingW.
  ///
  /// In ar, this message translates to:
  /// **'طلب جديد من العميل. الرد مطلوب لتأكيد الموعد.'**
  String get bkMsgPendingW;

  /// No description provided for @bkMsgAcceptedW.
  ///
  /// In ar, this message translates to:
  /// **'تم قبول الطلب. بيانات التواصل والعنوان ظاهرة الآن.'**
  String get bkMsgAcceptedW;

  /// No description provided for @bkMsgInProgressW.
  ///
  /// In ar, this message translates to:
  /// **'بدأ التنفيذ. يمكن تأكيد إتمام العمل بعد الانتهاء.'**
  String get bkMsgInProgressW;

  /// No description provided for @bkMsgCompletedW.
  ///
  /// In ar, this message translates to:
  /// **'تم إتمام الطلب. هذه الصفحة للعرض فقط.'**
  String get bkMsgCompletedW;

  /// No description provided for @bkMsgRejectedW.
  ///
  /// In ar, this message translates to:
  /// **'رفض الصنايعي الطلب.'**
  String get bkMsgRejectedW;

  /// No description provided for @bkMsgCancelledW.
  ///
  /// In ar, this message translates to:
  /// **'أُلغي الطلب. هذه الصفحة للعرض فقط.'**
  String get bkMsgCancelledW;

  /// No description provided for @bkRowWorker.
  ///
  /// In ar, this message translates to:
  /// **'الصنايعي'**
  String get bkRowWorker;

  /// No description provided for @bkRowCustomer.
  ///
  /// In ar, this message translates to:
  /// **'العميل'**
  String get bkRowCustomer;

  /// No description provided for @bkRowArea.
  ///
  /// In ar, this message translates to:
  /// **'المنطقة'**
  String get bkRowArea;

  /// No description provided for @bkRowPrice.
  ///
  /// In ar, this message translates to:
  /// **'السعر'**
  String get bkRowPrice;

  /// No description provided for @bkRowAddress.
  ///
  /// In ar, this message translates to:
  /// **'العنوان'**
  String get bkRowAddress;

  /// No description provided for @bkRowPhoneWorker.
  ///
  /// In ar, this message translates to:
  /// **'رقم هاتف الصنايعي'**
  String get bkRowPhoneWorker;

  /// No description provided for @bkRowPhoneCustomer.
  ///
  /// In ar, this message translates to:
  /// **'الهاتف'**
  String get bkRowPhoneCustomer;

  /// No description provided for @bkPhoneLockedPending.
  ///
  /// In ar, this message translates to:
  /// **'يظهر بعد قبول الطلب'**
  String get bkPhoneLockedPending;

  /// No description provided for @bkContactHidden.
  ///
  /// In ar, this message translates to:
  /// **'بيانات التواصل غير متاحة لهذا الحجز.'**
  String get bkContactHidden;

  /// No description provided for @bkWorkerLockNote.
  ///
  /// In ar, this message translates to:
  /// **'العنوان الكامل ورقم الهاتف يظهران بعد قبول الطلب.'**
  String get bkWorkerLockNote;

  /// No description provided for @bkBoxDescription.
  ///
  /// In ar, this message translates to:
  /// **'وصف المشكلة'**
  String get bkBoxDescription;

  /// No description provided for @bkBoxCustomerDescription.
  ///
  /// In ar, this message translates to:
  /// **'وصف العميل'**
  String get bkBoxCustomerDescription;

  /// No description provided for @bkBoxRejectReasonCustomer.
  ///
  /// In ar, this message translates to:
  /// **'سبب الرفض · الصنايعي'**
  String get bkBoxRejectReasonCustomer;

  /// No description provided for @bkBoxRejectReasonWorker.
  ///
  /// In ar, this message translates to:
  /// **'سبب الرفض'**
  String get bkBoxRejectReasonWorker;

  /// No description provided for @bkBoxCancelReason.
  ///
  /// In ar, this message translates to:
  /// **'سبب الإلغاء · {who}'**
  String bkBoxCancelReason(String who);

  /// No description provided for @bkBoxReviewCustomer.
  ///
  /// In ar, this message translates to:
  /// **'تقييمك'**
  String get bkBoxReviewCustomer;

  /// No description provided for @bkBoxReviewWorker.
  ///
  /// In ar, this message translates to:
  /// **'تقييم العميل'**
  String get bkBoxReviewWorker;

  /// No description provided for @bkRoleCustomer.
  ///
  /// In ar, this message translates to:
  /// **'العميل'**
  String get bkRoleCustomer;

  /// No description provided for @bkRoleWorker.
  ///
  /// In ar, this message translates to:
  /// **'الصنايعي'**
  String get bkRoleWorker;

  /// No description provided for @bkTimelineCustomer.
  ///
  /// In ar, this message translates to:
  /// **'مسار الحجز'**
  String get bkTimelineCustomer;

  /// No description provided for @bkTimelineWorker.
  ///
  /// In ar, this message translates to:
  /// **'مسار الطلب'**
  String get bkTimelineWorker;

  /// No description provided for @bkEvCreatedCustomer.
  ///
  /// In ar, this message translates to:
  /// **'طلب الحجز'**
  String get bkEvCreatedCustomer;

  /// No description provided for @bkEvCreatedWorker.
  ///
  /// In ar, this message translates to:
  /// **'تم استلام الطلب'**
  String get bkEvCreatedWorker;

  /// No description provided for @bkEvAcceptedCustomer.
  ///
  /// In ar, this message translates to:
  /// **'قبول الطلب'**
  String get bkEvAcceptedCustomer;

  /// No description provided for @bkEvAcceptedWorker.
  ///
  /// In ar, this message translates to:
  /// **'تم قبول الطلب'**
  String get bkEvAcceptedWorker;

  /// No description provided for @bkEvRejectedCustomer.
  ///
  /// In ar, this message translates to:
  /// **'رفض الطلب'**
  String get bkEvRejectedCustomer;

  /// No description provided for @bkEvRejectedWorker.
  ///
  /// In ar, this message translates to:
  /// **'تم رفض الطلب'**
  String get bkEvRejectedWorker;

  /// No description provided for @bkEvCancelledCustomer.
  ///
  /// In ar, this message translates to:
  /// **'إلغاء الحجز'**
  String get bkEvCancelledCustomer;

  /// No description provided for @bkEvCancelledWorker.
  ///
  /// In ar, this message translates to:
  /// **'تم إلغاء الطلب'**
  String get bkEvCancelledWorker;

  /// No description provided for @bkEvStarted.
  ///
  /// In ar, this message translates to:
  /// **'بدأ التنفيذ'**
  String get bkEvStarted;

  /// No description provided for @bkEvCompletedCustomer.
  ///
  /// In ar, this message translates to:
  /// **'اكتمل الحجز'**
  String get bkEvCompletedCustomer;

  /// No description provided for @bkEvCompletedWorker.
  ///
  /// In ar, this message translates to:
  /// **'تم إتمام العمل'**
  String get bkEvCompletedWorker;

  /// No description provided for @bkEvReason.
  ///
  /// In ar, this message translates to:
  /// **'السبب: {note}'**
  String bkEvReason(String note);

  /// No description provided for @bkAcceptRequest.
  ///
  /// In ar, this message translates to:
  /// **'قبول الطلب'**
  String get bkAcceptRequest;

  /// No description provided for @bkRejectRequest.
  ///
  /// In ar, this message translates to:
  /// **'رفض الطلب'**
  String get bkRejectRequest;

  /// No description provided for @bkStartWork.
  ///
  /// In ar, this message translates to:
  /// **'بدء التنفيذ'**
  String get bkStartWork;

  /// No description provided for @bkCompleteWork.
  ///
  /// In ar, this message translates to:
  /// **'تأكيد إتمام العمل'**
  String get bkCompleteWork;

  /// No description provided for @bkCancelRequest.
  ///
  /// In ar, this message translates to:
  /// **'إلغاء الطلب'**
  String get bkCancelRequest;

  /// No description provided for @bkCancelRequestWorker.
  ///
  /// In ar, this message translates to:
  /// **'إلغاء الطلب'**
  String get bkCancelRequestWorker;

  /// No description provided for @bkCancelBooking.
  ///
  /// In ar, this message translates to:
  /// **'إلغاء الحجز'**
  String get bkCancelBooking;

  /// No description provided for @bkReportProblem.
  ///
  /// In ar, this message translates to:
  /// **'الإبلاغ عن مشكلة'**
  String get bkReportProblem;

  /// No description provided for @bkRateWorker.
  ///
  /// In ar, this message translates to:
  /// **'تقييم الصنايعي'**
  String get bkRateWorker;

  /// No description provided for @bkFindAnother.
  ///
  /// In ar, this message translates to:
  /// **'البحث عن صنايعي آخر'**
  String get bkFindAnother;

  /// No description provided for @bkNoCancelNote.
  ///
  /// In ar, this message translates to:
  /// **'لا يمكن إلغاء الحجز بعد بدء التنفيذ.'**
  String get bkNoCancelNote;

  /// No description provided for @bkWorking.
  ///
  /// In ar, this message translates to:
  /// **'جارٍ المعالجة'**
  String get bkWorking;

  /// No description provided for @bkBack.
  ///
  /// In ar, this message translates to:
  /// **'رجوع'**
  String get bkBack;

  /// No description provided for @bkDoneAccepted.
  ///
  /// In ar, this message translates to:
  /// **'تم قبول الطلب. ظهرت بيانات التواصل والعنوان.'**
  String get bkDoneAccepted;

  /// No description provided for @bkDoneRejected.
  ///
  /// In ar, this message translates to:
  /// **'تم رفض الطلب.'**
  String get bkDoneRejected;

  /// No description provided for @bkDoneStarted.
  ///
  /// In ar, this message translates to:
  /// **'بدأ التنفيذ.'**
  String get bkDoneStarted;

  /// No description provided for @bkDoneCompleted.
  ///
  /// In ar, this message translates to:
  /// **'تم تأكيد إتمام العمل.'**
  String get bkDoneCompleted;

  /// No description provided for @bkDoneCancelled.
  ///
  /// In ar, this message translates to:
  /// **'تم الإلغاء.'**
  String get bkDoneCancelled;

  /// No description provided for @bkCancelPendingTitle.
  ///
  /// In ar, this message translates to:
  /// **'إلغاء الطلب؟'**
  String get bkCancelPendingTitle;

  /// No description provided for @bkCancelPendingBody.
  ///
  /// In ar, this message translates to:
  /// **'سيُبلَّغ الصنايعي بإلغاء طلبك. لا يمكن التراجع عن هذا الإجراء.'**
  String get bkCancelPendingBody;

  /// No description provided for @bkCompleteTitle.
  ///
  /// In ar, this message translates to:
  /// **'تأكيد إتمام العمل؟'**
  String get bkCompleteTitle;

  /// No description provided for @bkCompleteBody.
  ///
  /// In ar, this message translates to:
  /// **'سيصل إشعار للعميل بإتمام الطلب، ولا يمكن التعديل بعد التأكيد.'**
  String get bkCompleteBody;

  /// No description provided for @bkCompleteConfirm.
  ///
  /// In ar, this message translates to:
  /// **'تأكيد الإتمام'**
  String get bkCompleteConfirm;

  /// No description provided for @bkCustomerCancelTitle.
  ///
  /// In ar, this message translates to:
  /// **'سبب الإلغاء'**
  String get bkCustomerCancelTitle;

  /// No description provided for @bkCustomerCancelBody.
  ///
  /// In ar, this message translates to:
  /// **'اختيار السبب مطلوب لإتمام الإلغاء، وسيظهر للصنايعي.'**
  String get bkCustomerCancelBody;

  /// No description provided for @bkCustomerCancelReason1.
  ///
  /// In ar, this message translates to:
  /// **'تغيّر الموعد المناسب'**
  String get bkCustomerCancelReason1;

  /// No description provided for @bkCustomerCancelReason2.
  ///
  /// In ar, this message translates to:
  /// **'وجدت صنايعي آخر'**
  String get bkCustomerCancelReason2;

  /// No description provided for @bkCustomerCancelReason3.
  ///
  /// In ar, this message translates to:
  /// **'لم تعد الخدمة مطلوبة'**
  String get bkCustomerCancelReason3;

  /// No description provided for @bkCancelChoiceError.
  ///
  /// In ar, this message translates to:
  /// **'اختيار السبب مطلوب لإتمام الإلغاء.'**
  String get bkCancelChoiceError;

  /// No description provided for @bkCancelConfirm.
  ///
  /// In ar, this message translates to:
  /// **'تأكيد الإلغاء'**
  String get bkCancelConfirm;

  /// No description provided for @bkWorkerCancelTitle.
  ///
  /// In ar, this message translates to:
  /// **'سبب إلغاء الطلب'**
  String get bkWorkerCancelTitle;

  /// No description provided for @bkWorkerCancelBody.
  ///
  /// In ar, this message translates to:
  /// **'سيصل السبب إلى العميل. الإلغاء بعد القبول يتطلب سببًا.'**
  String get bkWorkerCancelBody;

  /// No description provided for @bkWorkerCancelReason1.
  ///
  /// In ar, this message translates to:
  /// **'ظرف طارئ'**
  String get bkWorkerCancelReason1;

  /// No description provided for @bkWorkerCancelReason2.
  ///
  /// In ar, this message translates to:
  /// **'تعذر الوصول إلى العنوان'**
  String get bkWorkerCancelReason2;

  /// No description provided for @bkWorkerCancelReason3.
  ///
  /// In ar, this message translates to:
  /// **'تغيّر نطاق العمل المطلوب'**
  String get bkWorkerCancelReason3;

  /// No description provided for @bkRejectTitle.
  ///
  /// In ar, this message translates to:
  /// **'سبب رفض الطلب'**
  String get bkRejectTitle;

  /// No description provided for @bkRejectBody.
  ///
  /// In ar, this message translates to:
  /// **'يظهر السبب للعميل. اختيار سبب واحد مطلوب.'**
  String get bkRejectBody;

  /// No description provided for @bkRejectReason1.
  ///
  /// In ar, this message translates to:
  /// **'لا يمكن الوصول إلى هذه المنطقة'**
  String get bkRejectReason1;

  /// No description provided for @bkRejectReason2.
  ///
  /// In ar, this message translates to:
  /// **'الموعد المطلوب غير مناسب'**
  String get bkRejectReason2;

  /// No description provided for @bkRejectReason3.
  ///
  /// In ar, this message translates to:
  /// **'الخدمة خارج التخصص'**
  String get bkRejectReason3;

  /// No description provided for @bkRejectChoiceError.
  ///
  /// In ar, this message translates to:
  /// **'اختيار سبب واحد مطلوب.'**
  String get bkRejectChoiceError;

  /// No description provided for @bkRejectConfirm.
  ///
  /// In ar, this message translates to:
  /// **'تأكيد الرفض'**
  String get bkRejectConfirm;

  /// No description provided for @bkRejectOtherError.
  ///
  /// In ar, this message translates to:
  /// **'يلزم كتابة السبب للمتابعة.'**
  String get bkRejectOtherError;

  /// No description provided for @bkReasonOther.
  ///
  /// In ar, this message translates to:
  /// **'سبب آخر'**
  String get bkReasonOther;

  /// No description provided for @bkReasonOtherShort.
  ///
  /// In ar, this message translates to:
  /// **'أخرى'**
  String get bkReasonOtherShort;

  /// No description provided for @bkReasonOtherHint.
  ///
  /// In ar, this message translates to:
  /// **'كتابة السبب هنا'**
  String get bkReasonOtherHint;

  /// No description provided for @bkReasonOtherError.
  ///
  /// In ar, this message translates to:
  /// **'كتابة السبب مطلوبة.'**
  String get bkReasonOtherError;

  /// No description provided for @rpTitle.
  ///
  /// In ar, this message translates to:
  /// **'الإبلاغ عن مشكلة'**
  String get rpTitle;

  /// No description provided for @rpInfo.
  ///
  /// In ar, this message translates to:
  /// **'لا يمكن إلغاء الطلب بعد التنفيذ. يمكن إرسال بلاغ إلى الإدارة.'**
  String get rpInfo;

  /// No description provided for @rpReasonTitle.
  ///
  /// In ar, this message translates to:
  /// **'سبب البلاغ'**
  String get rpReasonTitle;

  /// No description provided for @rpReasonOther.
  ///
  /// In ar, this message translates to:
  /// **'أخرى'**
  String get rpReasonOther;

  /// No description provided for @rpWorkerReason1.
  ///
  /// In ar, this message translates to:
  /// **'العميل لا يرد'**
  String get rpWorkerReason1;

  /// No description provided for @rpWorkerReason2.
  ///
  /// In ar, this message translates to:
  /// **'العنوان غير صحيح'**
  String get rpWorkerReason2;

  /// No description provided for @rpWorkerReason3.
  ///
  /// In ar, this message translates to:
  /// **'الطلب مختلف عن الوصف'**
  String get rpWorkerReason3;

  /// No description provided for @rpCustomerReason1.
  ///
  /// In ar, this message translates to:
  /// **'الصنايعي لا يرد'**
  String get rpCustomerReason1;

  /// No description provided for @rpCustomerReason2.
  ///
  /// In ar, this message translates to:
  /// **'العمل مختلف عن المتفق عليه'**
  String get rpCustomerReason2;

  /// No description provided for @rpCustomerReason3.
  ///
  /// In ar, this message translates to:
  /// **'سلوك غير لائق'**
  String get rpCustomerReason3;

  /// No description provided for @rpChoiceError.
  ///
  /// In ar, this message translates to:
  /// **'اختر سببًا للمتابعة.'**
  String get rpChoiceError;

  /// No description provided for @rpDetailsLabel.
  ///
  /// In ar, this message translates to:
  /// **'تفاصيل المشكلة'**
  String get rpDetailsLabel;

  /// No description provided for @rpDetailsHelper.
  ///
  /// In ar, this message translates to:
  /// **'يلزم وصف المشكلة بجملة واحدة على الأقل.'**
  String get rpDetailsHelper;

  /// No description provided for @rpDetailsError.
  ///
  /// In ar, this message translates to:
  /// **'يلزم وصف المشكلة للمتابعة.'**
  String get rpDetailsError;

  /// No description provided for @rpSend.
  ///
  /// In ar, this message translates to:
  /// **'إرسال البلاغ'**
  String get rpSend;

  /// No description provided for @rpSending.
  ///
  /// In ar, this message translates to:
  /// **'جارٍ إرسال البلاغ'**
  String get rpSending;

  /// No description provided for @rpSentSnack.
  ///
  /// In ar, this message translates to:
  /// **'تم إرسال البلاغ إلى الإدارة.'**
  String get rpSentSnack;

  /// No description provided for @rqTitle.
  ///
  /// In ar, this message translates to:
  /// **'الطلبات'**
  String get rqTitle;

  /// No description provided for @rqTabNew.
  ///
  /// In ar, this message translates to:
  /// **'طلبات جديدة'**
  String get rqTabNew;

  /// No description provided for @rqTabAccepted.
  ///
  /// In ar, this message translates to:
  /// **'مقبولة'**
  String get rqTabAccepted;

  /// No description provided for @rqTabInProgress.
  ///
  /// In ar, this message translates to:
  /// **'جارية'**
  String get rqTabInProgress;

  /// No description provided for @rqTabDone.
  ///
  /// In ar, this message translates to:
  /// **'مكتملة'**
  String get rqTabDone;

  /// No description provided for @rqEmptyNewTitle.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد طلبات جديدة'**
  String get rqEmptyNewTitle;

  /// No description provided for @rqEmptyNewBody.
  ///
  /// In ar, this message translates to:
  /// **'تظهر طلبات العملاء الجدد هنا فور وصولها.'**
  String get rqEmptyNewBody;

  /// No description provided for @rqEmptyAcceptedTitle.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد طلبات مقبولة'**
  String get rqEmptyAcceptedTitle;

  /// No description provided for @rqEmptyAcceptedBody.
  ///
  /// In ar, this message translates to:
  /// **'الطلبات التي تقبلها تظهر هنا حتى تبدأ تنفيذها.'**
  String get rqEmptyAcceptedBody;

  /// No description provided for @rqEmptyProgressTitle.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد طلبات جارية'**
  String get rqEmptyProgressTitle;

  /// No description provided for @rqEmptyProgressBody.
  ///
  /// In ar, this message translates to:
  /// **'الطلبات التي تبدأ تنفيذها تظهر هنا.'**
  String get rqEmptyProgressBody;

  /// No description provided for @rqEmptyDoneTitle.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد طلبات مكتملة'**
  String get rqEmptyDoneTitle;

  /// No description provided for @rqEmptyDoneBody.
  ///
  /// In ar, this message translates to:
  /// **'الطلبات التي تُتمّها تظهر هنا.'**
  String get rqEmptyDoneBody;

  /// No description provided for @rqRefreshList.
  ///
  /// In ar, this message translates to:
  /// **'تحديث القائمة'**
  String get rqRefreshList;

  /// No description provided for @cnHome.
  ///
  /// In ar, this message translates to:
  /// **'الرئيسية'**
  String get cnHome;

  /// No description provided for @cnBookings.
  ///
  /// In ar, this message translates to:
  /// **'حجوزاتي'**
  String get cnBookings;

  /// No description provided for @cnNotifications.
  ///
  /// In ar, this message translates to:
  /// **'الإشعارات'**
  String get cnNotifications;

  /// No description provided for @cnAccount.
  ///
  /// In ar, this message translates to:
  /// **'حسابي'**
  String get cnAccount;

  /// No description provided for @contactCall.
  ///
  /// In ar, this message translates to:
  /// **'اتصال'**
  String get contactCall;

  /// No description provided for @contactWhatsapp.
  ///
  /// In ar, this message translates to:
  /// **'واتساب'**
  String get contactWhatsapp;

  /// No description provided for @contactOpenFailed.
  ///
  /// In ar, this message translates to:
  /// **'تعذّر فتح التطبيق على هذا الجهاز.'**
  String get contactOpenFailed;

  /// No description provided for @pagedLoadingMore.
  ///
  /// In ar, this message translates to:
  /// **'جارٍ تحميل المزيد'**
  String get pagedLoadingMore;

  /// No description provided for @pagedStale.
  ///
  /// In ar, this message translates to:
  /// **'تعذّر تحديث البيانات. المعروض قد لا يكون محدّثًا.'**
  String get pagedStale;

  /// No description provided for @custGreeting.
  ///
  /// In ar, this message translates to:
  /// **'مرحبًا، {name}'**
  String custGreeting(String name);

  /// No description provided for @custGreetingSub.
  ///
  /// In ar, this message translates to:
  /// **'ما الخدمة التي تحتاجها اليوم؟'**
  String get custGreetingSub;

  /// No description provided for @custSearchHint.
  ///
  /// In ar, this message translates to:
  /// **'البحث عن صنايعي أو خدمة'**
  String get custSearchHint;

  /// No description provided for @custHomeOffline.
  ///
  /// In ar, this message translates to:
  /// **'لا يوجد اتصال بالإنترنت. بعض البيانات قد لا تكون محدّثة.'**
  String get custHomeOffline;

  /// No description provided for @custActiveBooking.
  ///
  /// In ar, this message translates to:
  /// **'حجزك النشط'**
  String get custActiveBooking;

  /// No description provided for @custCategoriesTitle.
  ///
  /// In ar, this message translates to:
  /// **'التصنيفات'**
  String get custCategoriesTitle;

  /// No description provided for @custTopRated.
  ///
  /// In ar, this message translates to:
  /// **'الأعلى تقييمًا'**
  String get custTopRated;

  /// No description provided for @custShowAll.
  ///
  /// In ar, this message translates to:
  /// **'عرض الكل'**
  String get custShowAll;

  /// No description provided for @custVerifiedWorker.
  ///
  /// In ar, this message translates to:
  /// **'صنايعي موثّق'**
  String get custVerifiedWorker;

  /// No description provided for @custViewProfile.
  ///
  /// In ar, this message translates to:
  /// **'عرض الملف'**
  String get custViewProfile;

  /// No description provided for @custPriceFrom.
  ///
  /// In ar, this message translates to:
  /// **'يبدأ من {price} ج.م'**
  String custPriceFrom(int price);

  /// No description provided for @custPriceNote.
  ///
  /// In ar, this message translates to:
  /// **'السعر النهائي يُتفق عليه مباشرة بين الطرفين.'**
  String get custPriceNote;

  /// No description provided for @custNoRatingsYet.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد تقييمات بعد'**
  String get custNoRatingsYet;

  /// No description provided for @custRatingCount.
  ///
  /// In ar, this message translates to:
  /// **'({count} تقييم)'**
  String custRatingCount(int count);

  /// No description provided for @custSearchTitle.
  ///
  /// In ar, this message translates to:
  /// **'البحث عن صنايعي'**
  String get custSearchTitle;

  /// No description provided for @custSearchLabel.
  ///
  /// In ar, this message translates to:
  /// **'البحث'**
  String get custSearchLabel;

  /// No description provided for @custSearchClear.
  ///
  /// In ar, this message translates to:
  /// **'مسح البحث'**
  String get custSearchClear;

  /// No description provided for @custSearchTooShort.
  ///
  /// In ar, this message translates to:
  /// **'يلزم حرفان على الأقل للبحث.'**
  String get custSearchTooShort;

  /// No description provided for @custChipCategory.
  ///
  /// In ar, this message translates to:
  /// **'التخصص'**
  String get custChipCategory;

  /// No description provided for @custChipArea.
  ///
  /// In ar, this message translates to:
  /// **'المنطقة'**
  String get custChipArea;

  /// No description provided for @custChipRating.
  ///
  /// In ar, this message translates to:
  /// **'أدنى تقييم'**
  String get custChipRating;

  /// No description provided for @custAllCategories.
  ///
  /// In ar, this message translates to:
  /// **'كل التخصصات'**
  String get custAllCategories;

  /// No description provided for @custAllAreas.
  ///
  /// In ar, this message translates to:
  /// **'كل المناطق'**
  String get custAllAreas;

  /// No description provided for @custResultsOne.
  ///
  /// In ar, this message translates to:
  /// **'صنايعي واحد في دمياط'**
  String get custResultsOne;

  /// No description provided for @custResultsTwo.
  ///
  /// In ar, this message translates to:
  /// **'صنايعيان في دمياط'**
  String get custResultsTwo;

  /// No description provided for @custResultsFew.
  ///
  /// In ar, this message translates to:
  /// **'{count} صنايعية في دمياط'**
  String custResultsFew(int count);

  /// No description provided for @custResultsMany.
  ///
  /// In ar, this message translates to:
  /// **'{count} صنايعي في دمياط'**
  String custResultsMany(int count);

  /// No description provided for @custEmptyTitle.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد نتائج مطابقة'**
  String get custEmptyTitle;

  /// No description provided for @custEmptyBody.
  ///
  /// In ar, this message translates to:
  /// **'يمكن تغيير التخصص أو اختيار منطقة أخرى في دمياط.'**
  String get custEmptyBody;

  /// No description provided for @custClearFilters.
  ///
  /// In ar, this message translates to:
  /// **'مسح الفلاتر'**
  String get custClearFilters;

  /// No description provided for @custFilterTitle.
  ///
  /// In ar, this message translates to:
  /// **'التصفية والترتيب'**
  String get custFilterTitle;

  /// No description provided for @custSortBy.
  ///
  /// In ar, this message translates to:
  /// **'الترتيب حسب'**
  String get custSortBy;

  /// No description provided for @custSortRating.
  ///
  /// In ar, this message translates to:
  /// **'الأعلى تقييمًا'**
  String get custSortRating;

  /// No description provided for @custSortPrice.
  ///
  /// In ar, this message translates to:
  /// **'الأقل سعرًا'**
  String get custSortPrice;

  /// No description provided for @custSortName.
  ///
  /// In ar, this message translates to:
  /// **'الاسم (أ - ي)'**
  String get custSortName;

  /// No description provided for @custFilterArea.
  ///
  /// In ar, this message translates to:
  /// **'المنطقة'**
  String get custFilterArea;

  /// No description provided for @custFilterMinRating.
  ///
  /// In ar, this message translates to:
  /// **'أدنى تقييم'**
  String get custFilterMinRating;

  /// No description provided for @custMinRatingAny.
  ///
  /// In ar, this message translates to:
  /// **'أي تقييم'**
  String get custMinRatingAny;

  /// No description provided for @custMinRating3.
  ///
  /// In ar, this message translates to:
  /// **'3 فأكثر'**
  String get custMinRating3;

  /// No description provided for @custMinRating4.
  ///
  /// In ar, this message translates to:
  /// **'4 فأكثر'**
  String get custMinRating4;

  /// No description provided for @custFilterApply.
  ///
  /// In ar, this message translates to:
  /// **'تطبيق'**
  String get custFilterApply;

  /// No description provided for @custFilterClear.
  ///
  /// In ar, this message translates to:
  /// **'مسح الكل'**
  String get custFilterClear;

  /// No description provided for @custProfileTitle.
  ///
  /// In ar, this message translates to:
  /// **'ملف الصنايعي'**
  String get custProfileTitle;

  /// No description provided for @custSectionCategories.
  ///
  /// In ar, this message translates to:
  /// **'التخصصات'**
  String get custSectionCategories;

  /// No description provided for @custSectionAreas.
  ///
  /// In ar, this message translates to:
  /// **'مناطق الخدمة'**
  String get custSectionAreas;

  /// No description provided for @custSectionBio.
  ///
  /// In ar, this message translates to:
  /// **'نبذة'**
  String get custSectionBio;

  /// No description provided for @custYearsLabel.
  ///
  /// In ar, this message translates to:
  /// **'سنوات الخبرة'**
  String get custYearsLabel;

  /// No description provided for @custYearsNone.
  ///
  /// In ar, this message translates to:
  /// **'أقل من سنة'**
  String get custYearsNone;

  /// No description provided for @custYearsOne.
  ///
  /// In ar, this message translates to:
  /// **'سنة واحدة'**
  String get custYearsOne;

  /// No description provided for @custYearsTwo.
  ///
  /// In ar, this message translates to:
  /// **'سنتان'**
  String get custYearsTwo;

  /// No description provided for @custYearsFew.
  ///
  /// In ar, this message translates to:
  /// **'{count} سنوات'**
  String custYearsFew(int count);

  /// No description provided for @custYearsMany.
  ///
  /// In ar, this message translates to:
  /// **'{count} سنة'**
  String custYearsMany(int count);

  /// No description provided for @custLockNote.
  ///
  /// In ar, this message translates to:
  /// **'رقم الهاتف والعنوان يظهران للطرفين بعد قبول الطلب فقط.'**
  String get custLockNote;

  /// No description provided for @custReviewsTitle.
  ///
  /// In ar, this message translates to:
  /// **'التقييمات ({count})'**
  String custReviewsTitle(int count);

  /// No description provided for @custShowAllReviews.
  ///
  /// In ar, this message translates to:
  /// **'عرض كل التقييمات'**
  String get custShowAllReviews;

  /// No description provided for @custAllReviewsTitle.
  ///
  /// In ar, this message translates to:
  /// **'كل التقييمات'**
  String get custAllReviewsTitle;

  /// No description provided for @custNoReviewsTitle.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد تقييمات بعد'**
  String get custNoReviewsTitle;

  /// No description provided for @custNoReviewsBody.
  ///
  /// In ar, this message translates to:
  /// **'تظهر التقييمات هنا بعد إتمام الحجوزات.'**
  String get custNoReviewsBody;

  /// No description provided for @custRequestService.
  ///
  /// In ar, this message translates to:
  /// **'طلب الخدمة'**
  String get custRequestService;

  /// No description provided for @nbTitle.
  ///
  /// In ar, this message translates to:
  /// **'طلب الخدمة'**
  String get nbTitle;

  /// No description provided for @nbInfo.
  ///
  /// In ar, this message translates to:
  /// **'هذا طلب وليس حجزًا مؤكدًا. الموعد لا يُعتمد حتى يقبله الصنايعي، والسعر النهائي يتفق عليه مباشرة.'**
  String get nbInfo;

  /// No description provided for @nbFieldCategory.
  ///
  /// In ar, this message translates to:
  /// **'التخصص'**
  String get nbFieldCategory;

  /// No description provided for @nbFieldDate.
  ///
  /// In ar, this message translates to:
  /// **'التاريخ'**
  String get nbFieldDate;

  /// No description provided for @nbDateHelper.
  ///
  /// In ar, this message translates to:
  /// **'اختيار تاريخ من اليوم فصاعدًا'**
  String get nbDateHelper;

  /// No description provided for @nbFieldTime.
  ///
  /// In ar, this message translates to:
  /// **'الوقت المطلوب'**
  String get nbFieldTime;

  /// No description provided for @nbTimeHelper.
  ///
  /// In ar, this message translates to:
  /// **'الوقت مطلوب وغير مؤكد'**
  String get nbTimeHelper;

  /// No description provided for @nbFieldArea.
  ///
  /// In ar, this message translates to:
  /// **'المنطقة'**
  String get nbFieldArea;

  /// No description provided for @nbFieldAddress.
  ///
  /// In ar, this message translates to:
  /// **'العنوان'**
  String get nbFieldAddress;

  /// No description provided for @nbAddressHelper.
  ///
  /// In ar, this message translates to:
  /// **'يظهر للصنايعي بعد قبول الطلب فقط'**
  String get nbAddressHelper;

  /// No description provided for @nbFieldDescription.
  ///
  /// In ar, this message translates to:
  /// **'وصف المشكلة'**
  String get nbFieldDescription;

  /// No description provided for @nbDescriptionHint.
  ///
  /// In ar, this message translates to:
  /// **'وصف المشكلة بالتفصيل'**
  String get nbDescriptionHint;

  /// No description provided for @nbDescriptionHelper.
  ///
  /// In ar, this message translates to:
  /// **'تفاصيل تفيد الصنايعي في التحضير'**
  String get nbDescriptionHelper;

  /// No description provided for @nbToday.
  ///
  /// In ar, this message translates to:
  /// **'اليوم'**
  String get nbToday;

  /// No description provided for @nbTomorrow.
  ///
  /// In ar, this message translates to:
  /// **'غدًا'**
  String get nbTomorrow;

  /// No description provided for @nbPickDateFirst.
  ///
  /// In ar, this message translates to:
  /// **'اختر التاريخ أولًا.'**
  String get nbPickDateFirst;

  /// No description provided for @nbNoTimesToday.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد أوقات متاحة اليوم. اختر يومًا آخر.'**
  String get nbNoTimesToday;

  /// No description provided for @nbErrCategory.
  ///
  /// In ar, this message translates to:
  /// **'اختيار التخصص مطلوب.'**
  String get nbErrCategory;

  /// No description provided for @nbErrArea.
  ///
  /// In ar, this message translates to:
  /// **'اختيار المنطقة مطلوب.'**
  String get nbErrArea;

  /// No description provided for @nbErrDateRequired.
  ///
  /// In ar, this message translates to:
  /// **'اختيار التاريخ مطلوب.'**
  String get nbErrDateRequired;

  /// No description provided for @nbErrDatePast.
  ///
  /// In ar, this message translates to:
  /// **'لا يمكن اختيار تاريخ في الماضي.'**
  String get nbErrDatePast;

  /// No description provided for @nbErrTimeRequired.
  ///
  /// In ar, this message translates to:
  /// **'اختيار الوقت مطلوب.'**
  String get nbErrTimeRequired;

  /// No description provided for @nbErrTimePast.
  ///
  /// In ar, this message translates to:
  /// **'اختر وقتًا لاحقًا من الآن.'**
  String get nbErrTimePast;

  /// No description provided for @nbErrAddress.
  ///
  /// In ar, this message translates to:
  /// **'العنوان مطلوب.'**
  String get nbErrAddress;

  /// No description provided for @nbErrDescription.
  ///
  /// In ar, this message translates to:
  /// **'وصف المشكلة مطلوب.'**
  String get nbErrDescription;

  /// No description provided for @nbSummaryTitle.
  ///
  /// In ar, this message translates to:
  /// **'ملخص الطلب'**
  String get nbSummaryTitle;

  /// No description provided for @nbSend.
  ///
  /// In ar, this message translates to:
  /// **'إرسال الطلب'**
  String get nbSend;

  /// No description provided for @nbSending.
  ///
  /// In ar, this message translates to:
  /// **'جارٍ إرسال الطلب'**
  String get nbSending;

  /// No description provided for @nbSentTitle.
  ///
  /// In ar, this message translates to:
  /// **'تم إرسال طلبك'**
  String get nbSentTitle;

  /// No description provided for @nbSentBody.
  ///
  /// In ar, this message translates to:
  /// **'بانتظار رد الصنايعي. الموعد المطلوب غير مؤكد حتى يقبل الطلب.'**
  String get nbSentBody;

  /// No description provided for @nbSentNext.
  ///
  /// In ar, this message translates to:
  /// **'ماذا بعد؟'**
  String get nbSentNext;

  /// No description provided for @nbSentStep1.
  ///
  /// In ar, this message translates to:
  /// **'يراجع الصنايعي الطلب ويقبله أو يرفضه.'**
  String get nbSentStep1;

  /// No description provided for @nbSentStep2.
  ///
  /// In ar, this message translates to:
  /// **'عند القبول يظهر رقم الهاتف والعنوان للطرفين.'**
  String get nbSentStep2;

  /// No description provided for @nbSentStep3.
  ///
  /// In ar, this message translates to:
  /// **'يُتفق على السعر النهائي والتفاصيل مباشرة.'**
  String get nbSentStep3;

  /// No description provided for @nbSentViewBookings.
  ///
  /// In ar, this message translates to:
  /// **'عرض حجوزاتي'**
  String get nbSentViewBookings;

  /// No description provided for @nbSentBackHome.
  ///
  /// In ar, this message translates to:
  /// **'العودة إلى الرئيسية'**
  String get nbSentBackHome;

  /// No description provided for @ntfTitle.
  ///
  /// In ar, this message translates to:
  /// **'الإشعارات'**
  String get ntfTitle;

  /// No description provided for @ntfMarkAllRead.
  ///
  /// In ar, this message translates to:
  /// **'تحديد الكل كمقروء'**
  String get ntfMarkAllRead;

  /// No description provided for @ntfGroupToday.
  ///
  /// In ar, this message translates to:
  /// **'اليوم'**
  String get ntfGroupToday;

  /// No description provided for @ntfGroupYesterday.
  ///
  /// In ar, this message translates to:
  /// **'أمس'**
  String get ntfGroupYesterday;

  /// No description provided for @ntfGroupOlder.
  ///
  /// In ar, this message translates to:
  /// **'الأقدم'**
  String get ntfGroupOlder;

  /// No description provided for @ntfEmptyTitle.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد إشعارات'**
  String get ntfEmptyTitle;

  /// No description provided for @ntfEmptyBody.
  ///
  /// In ar, this message translates to:
  /// **'تظهر هنا تحديثات حجوزاتك فور حدوثها.'**
  String get ntfEmptyBody;

  /// No description provided for @ntfNow.
  ///
  /// In ar, this message translates to:
  /// **'الآن'**
  String get ntfNow;

  /// No description provided for @ntfMinOne.
  ///
  /// In ar, this message translates to:
  /// **'منذ دقيقة'**
  String get ntfMinOne;

  /// No description provided for @ntfMinTwo.
  ///
  /// In ar, this message translates to:
  /// **'منذ دقيقتين'**
  String get ntfMinTwo;

  /// No description provided for @ntfMinFew.
  ///
  /// In ar, this message translates to:
  /// **'منذ {count} دقائق'**
  String ntfMinFew(int count);

  /// No description provided for @ntfMinMany.
  ///
  /// In ar, this message translates to:
  /// **'منذ {count} دقيقة'**
  String ntfMinMany(int count);

  /// No description provided for @ntfHourOne.
  ///
  /// In ar, this message translates to:
  /// **'منذ ساعة'**
  String get ntfHourOne;

  /// No description provided for @ntfHourTwo.
  ///
  /// In ar, this message translates to:
  /// **'منذ ساعتين'**
  String get ntfHourTwo;

  /// No description provided for @ntfHourFew.
  ///
  /// In ar, this message translates to:
  /// **'منذ {count} ساعات'**
  String ntfHourFew(int count);

  /// No description provided for @ntfHourMany.
  ///
  /// In ar, this message translates to:
  /// **'منذ {count} ساعة'**
  String ntfHourMany(int count);

  /// No description provided for @ntfYesterdayAt.
  ///
  /// In ar, this message translates to:
  /// **'أمس · {time}'**
  String ntfYesterdayAt(String time);

  /// No description provided for @rvTitle.
  ///
  /// In ar, this message translates to:
  /// **'تقييم الصنايعي'**
  String get rvTitle;

  /// No description provided for @rvEditInfo.
  ///
  /// In ar, this message translates to:
  /// **'يمكن تعديل التقييم خلال 7 أيام.'**
  String get rvEditInfo;

  /// No description provided for @rvLeftOne.
  ///
  /// In ar, this message translates to:
  /// **'المتبقي يوم واحد.'**
  String get rvLeftOne;

  /// No description provided for @rvLeftTwo.
  ///
  /// In ar, this message translates to:
  /// **'المتبقي يومان.'**
  String get rvLeftTwo;

  /// No description provided for @rvLeftMany.
  ///
  /// In ar, this message translates to:
  /// **'المتبقي {days} أيام.'**
  String rvLeftMany(int days);

  /// No description provided for @rvExpiredInfo.
  ///
  /// In ar, this message translates to:
  /// **'انتهت مهلة تعديل التقييم (7 أيام). تقييمك محفوظ للعرض فقط.'**
  String get rvExpiredInfo;

  /// No description provided for @rvRateLabel.
  ///
  /// In ar, this message translates to:
  /// **'تقييم الخدمة'**
  String get rvRateLabel;

  /// No description provided for @rvYourRating.
  ///
  /// In ar, this message translates to:
  /// **'تقييمك للخدمة'**
  String get rvYourRating;

  /// No description provided for @rvOutOf.
  ///
  /// In ar, this message translates to:
  /// **'{n} من 5'**
  String rvOutOf(int n);

  /// No description provided for @rvRatingRequired.
  ///
  /// In ar, this message translates to:
  /// **'اختيار التقييم مطلوب.'**
  String get rvRatingRequired;

  /// No description provided for @rvCommentLabel.
  ///
  /// In ar, this message translates to:
  /// **'تعليق (اختياري)'**
  String get rvCommentLabel;

  /// No description provided for @rvCommentHint.
  ///
  /// In ar, this message translates to:
  /// **'مشاركة تجربة الخدمة تفيد غيرك'**
  String get rvCommentHint;

  /// No description provided for @rvCommentHelper.
  ///
  /// In ar, this message translates to:
  /// **'لا يزيد التعليق عن {max} حرف'**
  String rvCommentHelper(int max);

  /// No description provided for @rvNote.
  ///
  /// In ar, this message translates to:
  /// **'التقييم مرة واحدة لكل حجز مكتمل، ويمكن تعديله خلال 7 أيام.'**
  String get rvNote;

  /// No description provided for @rvSend.
  ///
  /// In ar, this message translates to:
  /// **'إرسال التقييم'**
  String get rvSend;

  /// No description provided for @rvSending.
  ///
  /// In ar, this message translates to:
  /// **'جارٍ إرسال التقييم'**
  String get rvSending;

  /// No description provided for @rvSaveEdit.
  ///
  /// In ar, this message translates to:
  /// **'حفظ التعديل'**
  String get rvSaveEdit;

  /// No description provided for @rvSaving.
  ///
  /// In ar, this message translates to:
  /// **'جارٍ حفظ التعديل'**
  String get rvSaving;

  /// No description provided for @rvEditSaved.
  ///
  /// In ar, this message translates to:
  /// **'تم حفظ التعديل'**
  String get rvEditSaved;

  /// No description provided for @rvSentTitle.
  ///
  /// In ar, this message translates to:
  /// **'تم إرسال تقييمك'**
  String get rvSentTitle;

  /// No description provided for @rvSentBody.
  ///
  /// In ar, this message translates to:
  /// **'شكرًا لمشاركة رأيك. يمكن تعديل التقييم خلال 7 أيام من إرساله.'**
  String get rvSentBody;

  /// No description provided for @rvBackToBooking.
  ///
  /// In ar, this message translates to:
  /// **'العودة إلى الحجز'**
  String get rvBackToBooking;

  /// No description provided for @rvViewAllBookings.
  ///
  /// In ar, this message translates to:
  /// **'عرض كل حجوزاتي'**
  String get rvViewAllBookings;

  /// No description provided for @rvUnavailableTitle.
  ///
  /// In ar, this message translates to:
  /// **'التقييم غير متاح'**
  String get rvUnavailableTitle;

  /// No description provided for @rvUnavailableBody.
  ///
  /// In ar, this message translates to:
  /// **'يمكن تقييم الصنايعي بعد اكتمال الحجز فقط.'**
  String get rvUnavailableBody;

  /// No description provided for @rvEditButton.
  ///
  /// In ar, this message translates to:
  /// **'تعديل التقييم'**
  String get rvEditButton;

  /// No description provided for @rvErrNotAllowed.
  ///
  /// In ar, this message translates to:
  /// **'لا يمكن تقييم هذا الحجز الآن.'**
  String get rvErrNotAllowed;

  /// No description provided for @rvErrAlreadyExists.
  ///
  /// In ar, this message translates to:
  /// **'تم تقييم هذا الحجز من قبل.'**
  String get rvErrAlreadyExists;

  /// No description provided for @rvErrEditExpired.
  ///
  /// In ar, this message translates to:
  /// **'انتهت مهلة تعديل التقييم.'**
  String get rvErrEditExpired;

  /// No description provided for @accVerificationRow.
  ///
  /// In ar, this message translates to:
  /// **'حالة التوثيق'**
  String get accVerificationRow;

  /// No description provided for @accEditData.
  ///
  /// In ar, this message translates to:
  /// **'تعديل البيانات'**
  String get accEditData;

  /// No description provided for @accLanguage.
  ///
  /// In ar, this message translates to:
  /// **'اللغة'**
  String get accLanguage;

  /// No description provided for @accChangePassword.
  ///
  /// In ar, this message translates to:
  /// **'تغيير كلمة المرور'**
  String get accChangePassword;

  /// No description provided for @accLogoutTitle.
  ///
  /// In ar, this message translates to:
  /// **'تسجيل الخروج؟'**
  String get accLogoutTitle;

  /// No description provided for @accLogoutBody.
  ///
  /// In ar, this message translates to:
  /// **'سنحتاج إلى تسجيل الدخول مرة أخرى للوصول إلى حسابك وحجوزاتك.'**
  String get accLogoutBody;

  /// No description provided for @accLogoutCancel.
  ///
  /// In ar, this message translates to:
  /// **'إلغاء'**
  String get accLogoutCancel;

  /// No description provided for @acEditTitle.
  ///
  /// In ar, this message translates to:
  /// **'تعديل البيانات'**
  String get acEditTitle;

  /// No description provided for @acNameLabel.
  ///
  /// In ar, this message translates to:
  /// **'الاسم الكامل'**
  String get acNameLabel;

  /// No description provided for @acPhoneLabel.
  ///
  /// In ar, this message translates to:
  /// **'رقم الهاتف'**
  String get acPhoneLabel;

  /// No description provided for @acPhoneHelperCustomer.
  ///
  /// In ar, this message translates to:
  /// **'يظهر للصنايعي بعد قبول الطلب فقط.'**
  String get acPhoneHelperCustomer;

  /// No description provided for @acPhoneHelperWorker.
  ///
  /// In ar, this message translates to:
  /// **'يظهر للعميل بعد قبول الطلب فقط.'**
  String get acPhoneHelperWorker;

  /// No description provided for @acAreaLabel.
  ///
  /// In ar, this message translates to:
  /// **'المنطقة'**
  String get acAreaLabel;

  /// No description provided for @acEmailLabel.
  ///
  /// In ar, this message translates to:
  /// **'البريد الإلكتروني'**
  String get acEmailLabel;

  /// No description provided for @acEmailHelper.
  ///
  /// In ar, this message translates to:
  /// **'لا يمكن تغيير البريد الإلكتروني من هنا.'**
  String get acEmailHelper;

  /// No description provided for @acFixFields.
  ///
  /// In ar, this message translates to:
  /// **'يلزم استكمال الحقول الموضحة قبل المتابعة.'**
  String get acFixFields;

  /// No description provided for @acErrName.
  ///
  /// In ar, this message translates to:
  /// **'الاسم مطلوب.'**
  String get acErrName;

  /// No description provided for @acErrPhone.
  ///
  /// In ar, this message translates to:
  /// **'رقم الهاتف يجب أن يكون 11 رقمًا.'**
  String get acErrPhone;

  /// No description provided for @acErrArea.
  ///
  /// In ar, this message translates to:
  /// **'اختر منطقة صحيحة.'**
  String get acErrArea;

  /// No description provided for @acSave.
  ///
  /// In ar, this message translates to:
  /// **'حفظ التعديلات'**
  String get acSave;

  /// No description provided for @acSaving.
  ///
  /// In ar, this message translates to:
  /// **'جارٍ الحفظ'**
  String get acSaving;

  /// No description provided for @acSaved.
  ///
  /// In ar, this message translates to:
  /// **'تم حفظ التعديلات'**
  String get acSaved;

  /// No description provided for @acCurrentPasswordLabel.
  ///
  /// In ar, this message translates to:
  /// **'كلمة المرور الحالية'**
  String get acCurrentPasswordLabel;

  /// No description provided for @acNewPasswordLabel.
  ///
  /// In ar, this message translates to:
  /// **'كلمة المرور الجديدة'**
  String get acNewPasswordLabel;

  /// No description provided for @acNewPasswordHelper.
  ///
  /// In ar, this message translates to:
  /// **'8 أحرف على الأقل، وتشمل حرفًا ورقمًا.'**
  String get acNewPasswordHelper;

  /// No description provided for @acConfirmPasswordLabel.
  ///
  /// In ar, this message translates to:
  /// **'تأكيد كلمة المرور الجديدة'**
  String get acConfirmPasswordLabel;

  /// No description provided for @acChangePasswordButton.
  ///
  /// In ar, this message translates to:
  /// **'تغيير كلمة المرور'**
  String get acChangePasswordButton;

  /// No description provided for @acChangingPassword.
  ///
  /// In ar, this message translates to:
  /// **'جارٍ تغيير كلمة المرور'**
  String get acChangingPassword;

  /// No description provided for @acPasswordChanged.
  ///
  /// In ar, this message translates to:
  /// **'تم تغيير كلمة المرور'**
  String get acPasswordChanged;

  /// No description provided for @acErrCurrentRequired.
  ///
  /// In ar, this message translates to:
  /// **'كلمة المرور الحالية مطلوبة.'**
  String get acErrCurrentRequired;

  /// No description provided for @acErrCurrentWrong.
  ///
  /// In ar, this message translates to:
  /// **'كلمة المرور الحالية غير صحيحة.'**
  String get acErrCurrentWrong;

  /// No description provided for @acErrNewRequired.
  ///
  /// In ar, this message translates to:
  /// **'كلمة المرور الجديدة مطلوبة.'**
  String get acErrNewRequired;

  /// No description provided for @acErrNewShort.
  ///
  /// In ar, this message translates to:
  /// **'كلمة المرور الجديدة قصيرة: 8 أحرف على الأقل.'**
  String get acErrNewShort;

  /// No description provided for @acErrNewWeak.
  ///
  /// In ar, this message translates to:
  /// **'يلزم أن تشمل كلمة المرور حرفًا ورقمًا.'**
  String get acErrNewWeak;

  /// No description provided for @acErrNewSame.
  ///
  /// In ar, this message translates to:
  /// **'يجب أن تختلف كلمة المرور الجديدة عن الحالية.'**
  String get acErrNewSame;

  /// No description provided for @acErrMismatch.
  ///
  /// In ar, this message translates to:
  /// **'كلمتا المرور غير متطابقتين.'**
  String get acErrMismatch;

  /// No description provided for @lgsSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'اختيار لغة التطبيق.'**
  String get lgsSubtitle;

  /// No description provided for @lgsArabicSub.
  ///
  /// In ar, this message translates to:
  /// **'اللغة الافتراضية'**
  String get lgsArabicSub;

  /// No description provided for @lgsEnglishSub.
  ///
  /// In ar, this message translates to:
  /// **'الإنجليزية'**
  String get lgsEnglishSub;

  /// No description provided for @lgsNoteCurrent.
  ///
  /// In ar, this message translates to:
  /// **'هذه هي اللغة الحالية.'**
  String get lgsNoteCurrent;

  /// No description provided for @lgsNoteToEnglish.
  ///
  /// In ar, this message translates to:
  /// **'سيتغير اتجاه التطبيق ولغته إلى الإنجليزية.'**
  String get lgsNoteToEnglish;

  /// No description provided for @lgsNoteToArabic.
  ///
  /// In ar, this message translates to:
  /// **'سيتغير اتجاه التطبيق ولغته إلى العربية.'**
  String get lgsNoteToArabic;

  /// No description provided for @lgsApply.
  ///
  /// In ar, this message translates to:
  /// **'تطبيق'**
  String get lgsApply;

  /// No description provided for @adCatCountOne.
  ///
  /// In ar, this message translates to:
  /// **'تصنيف واحد'**
  String get adCatCountOne;

  /// No description provided for @adCatCountTwo.
  ///
  /// In ar, this message translates to:
  /// **'تصنيفان'**
  String get adCatCountTwo;

  /// No description provided for @adCatCountFew.
  ///
  /// In ar, this message translates to:
  /// **'{n} تصنيفات'**
  String adCatCountFew(int n);

  /// No description provided for @adCatCountMany.
  ///
  /// In ar, this message translates to:
  /// **'{n} تصنيفًا'**
  String adCatCountMany(int n);

  /// No description provided for @adCatActiveOf.
  ///
  /// In ar, this message translates to:
  /// **'{active} مفعّلة من {total}'**
  String adCatActiveOf(int active, int total);

  /// No description provided for @adCatActive.
  ///
  /// In ar, this message translates to:
  /// **'نشط · يظهر للعملاء'**
  String get adCatActive;

  /// No description provided for @adCatInactive.
  ///
  /// In ar, this message translates to:
  /// **'غير نشط · مخفي عن العملاء'**
  String get adCatInactive;

  /// No description provided for @adCatToggleLabel.
  ///
  /// In ar, this message translates to:
  /// **'تفعيل تصنيف {name}'**
  String adCatToggleLabel(String name);

  /// No description provided for @adCatEditTooltip.
  ///
  /// In ar, this message translates to:
  /// **'تعديل'**
  String get adCatEditTooltip;

  /// No description provided for @adCatAdd.
  ///
  /// In ar, this message translates to:
  /// **'إضافة تصنيف'**
  String get adCatAdd;

  /// No description provided for @adCatOffline.
  ///
  /// In ar, this message translates to:
  /// **'لا يوجد اتصال بالإنترنت. لا يمكن تغيير التصنيفات الآن.'**
  String get adCatOffline;

  /// No description provided for @adCatLoadErrorTitle.
  ///
  /// In ar, this message translates to:
  /// **'تعذّر تحميل التصنيفات'**
  String get adCatLoadErrorTitle;

  /// No description provided for @adCatLoadErrorBody.
  ///
  /// In ar, this message translates to:
  /// **'يرجى التحقق من الاتصال والمحاولة مرة أخرى.'**
  String get adCatLoadErrorBody;

  /// No description provided for @adCatSaveFailed.
  ///
  /// In ar, this message translates to:
  /// **'تعذّر حفظ التغيير. يرجى المحاولة مرة أخرى.'**
  String get adCatSaveFailed;

  /// No description provided for @adCatSheetAddTitle.
  ///
  /// In ar, this message translates to:
  /// **'إضافة تصنيف'**
  String get adCatSheetAddTitle;

  /// No description provided for @adCatSheetEditTitle.
  ///
  /// In ar, this message translates to:
  /// **'تعديل التصنيف'**
  String get adCatSheetEditTitle;

  /// No description provided for @adCatNameLabel.
  ///
  /// In ar, this message translates to:
  /// **'اسم التصنيف'**
  String get adCatNameLabel;

  /// No description provided for @adCatNameHint.
  ///
  /// In ar, this message translates to:
  /// **'مثال: تركيب ستائر'**
  String get adCatNameHint;

  /// No description provided for @adCatNameHelper.
  ///
  /// In ar, this message translates to:
  /// **'يظهر للعملاء في البحث والحجز.'**
  String get adCatNameHelper;

  /// No description provided for @adCatIconLabel.
  ///
  /// In ar, this message translates to:
  /// **'الأيقونة'**
  String get adCatIconLabel;

  /// No description provided for @adCatIconLocked.
  ///
  /// In ar, this message translates to:
  /// **'أيقونات التصنيفات الأساسية ثابتة ولا يمكن تغييرها.'**
  String get adCatIconLocked;

  /// No description provided for @adCatErrName.
  ///
  /// In ar, this message translates to:
  /// **'يلزم إدخال اسم التصنيف.'**
  String get adCatErrName;

  /// No description provided for @adCatErrNameLong.
  ///
  /// In ar, this message translates to:
  /// **'اسم التصنيف طويل: 30 حرفًا كحد أقصى.'**
  String get adCatErrNameLong;

  /// No description provided for @adCatErrTaken.
  ///
  /// In ar, this message translates to:
  /// **'يوجد تصنيف بهذا الاسم بالفعل.'**
  String get adCatErrTaken;

  /// No description provided for @adCatErrIcon.
  ///
  /// In ar, this message translates to:
  /// **'يلزم اختيار أيقونة.'**
  String get adCatErrIcon;

  /// No description provided for @adCatAddButton.
  ///
  /// In ar, this message translates to:
  /// **'إضافة'**
  String get adCatAddButton;

  /// No description provided for @adCatSaveButton.
  ///
  /// In ar, this message translates to:
  /// **'حفظ التعديل'**
  String get adCatSaveButton;

  /// No description provided for @adCatSaving.
  ///
  /// In ar, this message translates to:
  /// **'جارٍ الحفظ'**
  String get adCatSaving;

  /// No description provided for @adCatCancel.
  ///
  /// In ar, this message translates to:
  /// **'إلغاء'**
  String get adCatCancel;

  /// No description provided for @adCatDeactivateTitle.
  ///
  /// In ar, this message translates to:
  /// **'تعطيل تصنيف «{name}»؟'**
  String adCatDeactivateTitle(String name);

  /// No description provided for @adCatDeactivateBody.
  ///
  /// In ar, this message translates to:
  /// **'لن يظهر التصنيف للعملاء في البحث والحجز. الحجوزات الحالية لا تتأثر.'**
  String get adCatDeactivateBody;

  /// No description provided for @adCatDeactivateConfirm.
  ///
  /// In ar, this message translates to:
  /// **'تعطيل'**
  String get adCatDeactivateConfirm;

  /// No description provided for @adCatDeactivatedSnack.
  ///
  /// In ar, this message translates to:
  /// **'تم تعطيل تصنيف «{name}».'**
  String adCatDeactivatedSnack(String name);

  /// No description provided for @adCatActivatedSnack.
  ///
  /// In ar, this message translates to:
  /// **'تم تفعيل تصنيف «{name}».'**
  String adCatActivatedSnack(String name);

  /// No description provided for @adCatUndo.
  ///
  /// In ar, this message translates to:
  /// **'تراجع'**
  String get adCatUndo;

  /// No description provided for @adCatAddedSnack.
  ///
  /// In ar, this message translates to:
  /// **'تمت إضافة تصنيف «{name}».'**
  String adCatAddedSnack(String name);

  /// No description provided for @adCatEditedSnack.
  ///
  /// In ar, this message translates to:
  /// **'تم حفظ التعديل.'**
  String get adCatEditedSnack;

  /// No description provided for @errTooManyRequests.
  ///
  /// In ar, this message translates to:
  /// **'محاولات كثيرة في وقت قصير. يرجى الانتظار دقيقة ثم المحاولة مرة أخرى.'**
  String get errTooManyRequests;

  /// No description provided for @loginStaffLink.
  ///
  /// In ar, this message translates to:
  /// **'دخول فريق الإدارة'**
  String get loginStaffLink;

  /// No description provided for @adLoginBackToLogin.
  ///
  /// In ar, this message translates to:
  /// **'الرجوع إلى تسجيل الدخول'**
  String get adLoginBackToLogin;

  /// No description provided for @termsReadLink.
  ///
  /// In ar, this message translates to:
  /// **'قراءة الشروط وسياسة الخصوصية'**
  String get termsReadLink;

  /// No description provided for @legalTitle.
  ///
  /// In ar, this message translates to:
  /// **'الشروط والخصوصية'**
  String get legalTitle;

  /// No description provided for @legalTabTerms.
  ///
  /// In ar, this message translates to:
  /// **'الشروط'**
  String get legalTabTerms;

  /// No description provided for @legalTabPrivacy.
  ///
  /// In ar, this message translates to:
  /// **'الخصوصية'**
  String get legalTabPrivacy;

  /// No description provided for @accTermsRow.
  ///
  /// In ar, this message translates to:
  /// **'الشروط والخصوصية'**
  String get accTermsRow;

  /// No description provided for @accDeleteRow.
  ///
  /// In ar, this message translates to:
  /// **'حذف الحساب'**
  String get accDeleteRow;

  /// No description provided for @accEditWorkProfile.
  ///
  /// In ar, this message translates to:
  /// **'تعديل ملف العمل'**
  String get accEditWorkProfile;

  /// No description provided for @wpEditTitle.
  ///
  /// In ar, this message translates to:
  /// **'تعديل ملف العمل'**
  String get wpEditTitle;

  /// No description provided for @wpEditSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'تظهر التعديلات للعملاء فور الحفظ. الصورة والوثائق لا تتغير من هنا.'**
  String get wpEditSubtitle;

  /// No description provided for @wpSaved.
  ///
  /// In ar, this message translates to:
  /// **'تم حفظ التعديلات'**
  String get wpSaved;

  /// No description provided for @dlTitle.
  ///
  /// In ar, this message translates to:
  /// **'حذف الحساب'**
  String get dlTitle;

  /// No description provided for @dlHeading.
  ///
  /// In ar, this message translates to:
  /// **'حذف الحساب نهائي'**
  String get dlHeading;

  /// No description provided for @dlIntro.
  ///
  /// In ar, this message translates to:
  /// **'لا يمكن التراجع عن الحذف. ستُغلق جلساتك على كل الأجهزة ولن تتمكن من استعادة الحساب.'**
  String get dlIntro;

  /// No description provided for @dlErasedTitle.
  ///
  /// In ar, this message translates to:
  /// **'ما الذي سيُمسح'**
  String get dlErasedTitle;

  /// No description provided for @dlErasedIdentity.
  ///
  /// In ar, this message translates to:
  /// **'الاسم والبريد الإلكتروني ورقم الهاتف والمنطقة'**
  String get dlErasedIdentity;

  /// No description provided for @dlErasedWorkerFiles.
  ///
  /// In ar, this message translates to:
  /// **'صورتك ووثائقك وبيانات ملف العمل، ويختفي ملفك من البحث'**
  String get dlErasedWorkerFiles;

  /// No description provided for @dlErasedAddresses.
  ///
  /// In ar, this message translates to:
  /// **'عنوان حجوزاتك القديمة'**
  String get dlErasedAddresses;

  /// No description provided for @dlErasedNotifications.
  ///
  /// In ar, this message translates to:
  /// **'الإشعارات ورموز التأكيد'**
  String get dlErasedNotifications;

  /// No description provided for @dlErasedSessions.
  ///
  /// In ar, this message translates to:
  /// **'جلسات الدخول على كل الأجهزة'**
  String get dlErasedSessions;

  /// No description provided for @dlKeptTitle.
  ///
  /// In ar, this message translates to:
  /// **'ما الذي سيبقى'**
  String get dlKeptTitle;

  /// No description provided for @dlKeptHistory.
  ///
  /// In ar, this message translates to:
  /// **'سجل الحجوزات والتقييمات القديمة يظل ظاهرًا للطرف الآخر باسم «حساب محذوف» دون أي بيانات تعريفية'**
  String get dlKeptHistory;

  /// No description provided for @dlKeptEmailFree.
  ///
  /// In ar, this message translates to:
  /// **'يصبح بريدك الإلكتروني متاحًا للتسجيل من جديد'**
  String get dlKeptEmailFree;

  /// No description provided for @dlPasswordLabel.
  ///
  /// In ar, this message translates to:
  /// **'كلمة المرور'**
  String get dlPasswordLabel;

  /// No description provided for @dlPasswordHelper.
  ///
  /// In ar, this message translates to:
  /// **'نطلبها للتأكد من أنك صاحب الحساب'**
  String get dlPasswordHelper;

  /// No description provided for @dlErrPasswordRequired.
  ///
  /// In ar, this message translates to:
  /// **'كلمة المرور مطلوبة'**
  String get dlErrPasswordRequired;

  /// No description provided for @dlErrPasswordWrong.
  ///
  /// In ar, this message translates to:
  /// **'كلمة المرور غير صحيحة'**
  String get dlErrPasswordWrong;

  /// No description provided for @dlPrivacyLink.
  ///
  /// In ar, this message translates to:
  /// **'كيف نتعامل مع بياناتك: سياسة الخصوصية'**
  String get dlPrivacyLink;

  /// No description provided for @dlButton.
  ///
  /// In ar, this message translates to:
  /// **'حذف حسابي نهائيًا'**
  String get dlButton;

  /// No description provided for @dlButtonBusy.
  ///
  /// In ar, this message translates to:
  /// **'جارٍ الحذف'**
  String get dlButtonBusy;

  /// No description provided for @dlConfirmTitle.
  ///
  /// In ar, this message translates to:
  /// **'حذف الحساب نهائيًا؟'**
  String get dlConfirmTitle;

  /// No description provided for @dlConfirmBody.
  ///
  /// In ar, this message translates to:
  /// **'لن تتمكن من استعادة الحساب بعد الحذف.'**
  String get dlConfirmBody;

  /// No description provided for @dlConfirmAction.
  ///
  /// In ar, this message translates to:
  /// **'حذف الحساب'**
  String get dlConfirmAction;

  /// No description provided for @dlDoneSnack.
  ///
  /// In ar, this message translates to:
  /// **'تم حذف حسابك'**
  String get dlDoneSnack;

  /// No description provided for @dlActiveBookings.
  ///
  /// In ar, this message translates to:
  /// **'لا يمكن حذف الحساب لوجود حجز جارٍ (جديد أو مقبول أو قيد التنفيذ). يلزم إنهاؤه أو إلغاؤه أولًا.'**
  String get dlActiveBookings;

  /// No description provided for @dlViewBookings.
  ///
  /// In ar, this message translates to:
  /// **'عرض الحجوزات'**
  String get dlViewBookings;

  /// No description provided for @adReportsRow.
  ///
  /// In ar, this message translates to:
  /// **'البلاغات'**
  String get adReportsRow;

  /// No description provided for @adReportsTitle.
  ///
  /// In ar, this message translates to:
  /// **'البلاغات'**
  String get adReportsTitle;

  /// No description provided for @adReportsEmptyTitle.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد بلاغات'**
  String get adReportsEmptyTitle;

  /// No description provided for @adReportsEmptyBody.
  ///
  /// In ar, this message translates to:
  /// **'تظهر هنا البلاغات التي يرسلها العملاء والصنايعية من الحجوزات الجارية.'**
  String get adReportsEmptyBody;

  /// No description provided for @adReportFrom.
  ///
  /// In ar, this message translates to:
  /// **'مقدّم البلاغ'**
  String get adReportFrom;

  /// No description provided for @adReportAbout.
  ///
  /// In ar, this message translates to:
  /// **'المُبلَّغ عنه'**
  String get adReportAbout;

  /// No description provided for @adReportMessage.
  ///
  /// In ar, this message translates to:
  /// **'نص البلاغ'**
  String get adReportMessage;

  /// No description provided for @adReportBooking.
  ///
  /// In ar, this message translates to:
  /// **'الطلب'**
  String get adReportBooking;

  /// No description provided for @adReportSuspended.
  ///
  /// In ar, this message translates to:
  /// **'الحساب موقوف'**
  String get adReportSuspended;

  /// No description provided for @adReportDeleted.
  ///
  /// In ar, this message translates to:
  /// **'الحساب محذوف'**
  String get adReportDeleted;

  /// No description provided for @adSuspendAction.
  ///
  /// In ar, this message translates to:
  /// **'إيقاف الحساب'**
  String get adSuspendAction;

  /// No description provided for @adSuspendTitle.
  ///
  /// In ar, this message translates to:
  /// **'إيقاف الحساب؟'**
  String get adSuspendTitle;

  /// No description provided for @adSuspendBody.
  ///
  /// In ar, this message translates to:
  /// **'لن يتمكن {name} من تسجيل الدخول أو استخدام التطبيق، وسيختفي من نتائج البحث إن كان صنايعيًا. يمكنك إعادة التفعيل في أي وقت.'**
  String adSuspendBody(String name);

  /// No description provided for @adSuspendConfirm.
  ///
  /// In ar, this message translates to:
  /// **'إيقاف الحساب'**
  String get adSuspendConfirm;

  /// No description provided for @adSuspendDone.
  ///
  /// In ar, this message translates to:
  /// **'تم إيقاف الحساب'**
  String get adSuspendDone;

  /// No description provided for @adReactivateAction.
  ///
  /// In ar, this message translates to:
  /// **'إعادة تفعيل الحساب'**
  String get adReactivateAction;

  /// No description provided for @adReactivateTitle.
  ///
  /// In ar, this message translates to:
  /// **'إعادة تفعيل الحساب؟'**
  String get adReactivateTitle;

  /// No description provided for @adReactivateBody.
  ///
  /// In ar, this message translates to:
  /// **'سيتمكن {name} من تسجيل الدخول واستخدام التطبيق من جديد.'**
  String adReactivateBody(String name);

  /// No description provided for @adReactivateConfirm.
  ///
  /// In ar, this message translates to:
  /// **'إعادة التفعيل'**
  String get adReactivateConfirm;

  /// No description provided for @adReactivateDone.
  ///
  /// In ar, this message translates to:
  /// **'تمت إعادة تفعيل الحساب'**
  String get adReactivateDone;

  /// No description provided for @nbPhotosTitle.
  ///
  /// In ar, this message translates to:
  /// **'صور المشكلة (اختياري)'**
  String get nbPhotosTitle;

  /// No description provided for @nbPhotosHelper.
  ///
  /// In ar, this message translates to:
  /// **'حتى 3 صور بصيغة JPG أو PNG، وحجم الصورة حتى 5 ميجابايت. تساعد الصنايعي على فهم المشكلة والتحضير لها.'**
  String get nbPhotosHelper;

  /// No description provided for @nbPhotosAdd.
  ///
  /// In ar, this message translates to:
  /// **'إضافة صورة'**
  String get nbPhotosAdd;

  /// No description provided for @nbPhotosRemove.
  ///
  /// In ar, this message translates to:
  /// **'حذف'**
  String get nbPhotosRemove;

  /// No description provided for @nbPhotoErrType.
  ///
  /// In ar, this message translates to:
  /// **'الصورة غير صالحة. الصيغ المسموحة: JPG أو PNG.'**
  String get nbPhotoErrType;

  /// No description provided for @nbSendingPhotos.
  ///
  /// In ar, this message translates to:
  /// **'جارٍ رفع الصور'**
  String get nbSendingPhotos;

  /// No description provided for @nbSentPhotosFailed.
  ///
  /// In ar, this message translates to:
  /// **'تم إرسال طلبك، لكن تعذّر رفع بعض الصور. يمكنك وصف المشكلة للصنايعي عند التواصل معه بعد القبول.'**
  String get nbSentPhotosFailed;

  /// No description provided for @bkBoxPhotos.
  ///
  /// In ar, this message translates to:
  /// **'صور المشكلة'**
  String get bkBoxPhotos;

  /// No description provided for @bkPhotoLoadFailed.
  ///
  /// In ar, this message translates to:
  /// **'تعذّر تحميل الصورة. اضغط لإعادة المحاولة.'**
  String get bkPhotoLoadFailed;

  /// No description provided for @dlErasedPhotos.
  ///
  /// In ar, this message translates to:
  /// **'صور المشكلة التي أرفقتها بطلباتك'**
  String get dlErasedPhotos;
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
