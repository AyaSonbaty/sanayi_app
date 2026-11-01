// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appName => 'صنايعي';

  @override
  String get splashTagline => 'الصنايعية في دمياط في مكان واحد';

  @override
  String get languageTitle => 'اختيار اللغة';

  @override
  String get languageSubtitle =>
      'العربية هي اللغة الافتراضية، ويمكن تغييرها لاحقًا من الإعدادات.';

  @override
  String get languageArabicSub => 'اللغة الافتراضية';

  @override
  String get languageEnglishSub => 'الإنجليزية';

  @override
  String get continueButton => 'متابعة';

  @override
  String get welcomeHeadline => 'صنايعي موثّق لكل مهمة في دمياط';

  @override
  String get welcomeBody =>
      'طلب الخدمة ومتابعة حالة الحجز من مكان واحد، مع صنايعية تمت مراجعتهم.';

  @override
  String get createAccount => 'إنشاء حساب';

  @override
  String get haveAccount => 'لدي حساب بالفعل';

  @override
  String get categoryPlumbing => 'سباكة';

  @override
  String get categoryElectrical => 'كهرباء';

  @override
  String get categoryCarpentry => 'نجارة';

  @override
  String get categoryPainting => 'نقاشة';

  @override
  String get passwordRuleLength => '8 أحرف على الأقل';

  @override
  String get passwordRuleLetter => 'حرف واحد على الأقل';

  @override
  String get passwordRuleDigit => 'رقم واحد على الأقل';

  @override
  String get accountTypeCustomer => 'عميل';

  @override
  String get accountTypeWorker => 'صنايعي';

  @override
  String get showPassword => 'إظهار كلمة المرور';

  @override
  String get hidePassword => 'إخفاء كلمة المرور';

  @override
  String get retry => 'إعادة المحاولة';

  @override
  String get sending => 'جارٍ الإرسال';

  @override
  String get createAccountButton => 'إنشاء الحساب';

  @override
  String get verifyEmailTitle => 'تأكيد البريد الإلكتروني';

  @override
  String get accountTypeLabel => 'نوع الحساب';

  @override
  String get fullNameLabel => 'الاسم بالكامل';

  @override
  String get fullNameHint => 'مثال: أحمد حسن';

  @override
  String get fullNameHelper => 'الاسم الظاهر في الملف الشخصي';

  @override
  String get emailLabel => 'البريد الإلكتروني';

  @override
  String get emailHint => 'name@example.com';

  @override
  String get emailHelperRegister => 'سنرسل رمز التأكيد إلى هذا البريد';

  @override
  String get phoneLabel => 'رقم الهاتف';

  @override
  String get phoneHint => '01001234567';

  @override
  String get phoneHelper => 'رقم مصري مكوّن من 11 رقمًا';

  @override
  String get passwordLabel => 'كلمة المرور';

  @override
  String get passwordHelperStrong => 'اختيار كلمة مرور قوية';

  @override
  String get termsLabel => 'أوافق على الشروط والأحكام وسياسة الخصوصية';

  @override
  String get errNameRequired => 'الاسم مطلوب.';

  @override
  String get errNameTooLong => 'الاسم طويل جدًا.';

  @override
  String get errEmailRequired => 'البريد الإلكتروني مطلوب.';

  @override
  String get errEmailInvalid => 'صيغة البريد الإلكتروني غير صحيحة.';

  @override
  String get errEmailTaken => 'هذا البريد الإلكتروني مسجّل بالفعل.';

  @override
  String get errPhoneInvalid => 'رقم الهاتف يجب أن يتكون من 11 رقمًا.';

  @override
  String get errPasswordWeak => 'كلمة المرور لا تستوفي الشروط.';

  @override
  String get errTermsRequired => 'الموافقة على الشروط مطلوبة للمتابعة.';

  @override
  String get errNetwork => 'لا يوجد اتصال بالإنترنت.';

  @override
  String get errUnexpected =>
      'حدث خطأ غير متوقع. يمكن المحاولة مرة أخرى بعد لحظات.';

  @override
  String get errEmailSendFailed =>
      'تعذّر إرسال البريد. يمكن المحاولة مرة أخرى بعد لحظات.';

  @override
  String get verifyHeading => 'إدخال رمز التأكيد';

  @override
  String get verifyBody => 'أرسلنا رمزًا من 6 أرقام إلى';

  @override
  String get verifyButton => 'تأكيد';

  @override
  String get resendCode => 'إعادة إرسال الرمز';

  @override
  String get sendNewCode => 'إرسال رمز جديد';

  @override
  String get changeEmail => 'تغيير البريد الإلكتروني';

  @override
  String get codeSentInfo => 'أرسلنا رمزًا إلى بريدك الإلكتروني.';

  @override
  String get errOtpExpired => 'انتهت صلاحية الرمز. يمكن طلب رمز جديد.';

  @override
  String get errOtpTooMany => 'استنفدت المحاولات المتاحة. يمكن طلب رمز جديد.';

  @override
  String resendCountdown(String time) {
    return 'يمكن إعادة إرسال الرمز بعد $time';
  }

  @override
  String errOtpInvalid(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تبقّت $count محاولات.',
      two: 'تبقّت محاولتان.',
      one: 'تبقّت محاولة واحدة.',
    );
    return 'الرمز غير صحيح. $_temp0';
  }

  @override
  String get loginTitle => 'تسجيل الدخول';

  @override
  String get loginHeading => 'مرحبًا بعودتك';

  @override
  String get loginSubtitle => 'تسجيل الدخول للوصول إلى الحجوزات والإشعارات.';

  @override
  String get loginButton => 'تسجيل الدخول';

  @override
  String get signingIn => 'جارٍ تسجيل الدخول';

  @override
  String get forgotPasswordLink => 'نسيت كلمة المرور؟';

  @override
  String get createNewAccount => 'إنشاء حساب جديد';

  @override
  String get errPasswordRequired => 'كلمة المرور مطلوبة.';

  @override
  String get errInvalidCredentials =>
      'البريد الإلكتروني أو كلمة المرور غير صحيحة.';

  @override
  String get errAccountDisabled => 'هذا الحساب موقوف حاليًا.';

  @override
  String get forgotTitle => 'نسيت كلمة المرور';

  @override
  String get forgotHeading => 'نسيت كلمة المرور؟';

  @override
  String get forgotBody =>
      'كتابة البريد الإلكتروني المسجّل لإرسال رمز إعادة التعيين.';

  @override
  String get sendCodeButton => 'إرسال الرمز';

  @override
  String get backToLogin => 'العودة إلى تسجيل الدخول';

  @override
  String get forgotSentInfo =>
      'إذا كان البريد مسجّلًا لدينا فسيصلك رمز إعادة التعيين خلال دقائق.';

  @override
  String get resetTitle => 'إعادة التعيين';

  @override
  String get resetHeading => 'كلمة مرور جديدة';

  @override
  String get resetBody =>
      'إدخال الرمز المرسل إلى البريد الإلكتروني، ثم اختيار كلمة مرور جديدة.';

  @override
  String get codeLabel => 'رمز التحقق';

  @override
  String get codeHint => '000000';

  @override
  String get codeHelper => '6 أرقام';

  @override
  String get newPasswordLabel => 'كلمة المرور الجديدة';

  @override
  String get confirmPasswordLabel => 'تأكيد كلمة المرور';

  @override
  String get confirmPasswordHelper => 'إعادة كتابة كلمة المرور نفسها';

  @override
  String get savePasswordButton => 'حفظ كلمة المرور';

  @override
  String get errCodeInvalid => 'الرمز غير صحيح.';

  @override
  String get errPasswordMismatch => 'كلمتا المرور غير متطابقتين.';

  @override
  String get resetSuccessTitle => 'تم تغيير كلمة المرور';

  @override
  String get resetSuccessBody => 'يمكن الآن تسجيل الدخول بكلمة المرور الجديدة.';

  @override
  String get logoutButton => 'تسجيل الخروج';
}
