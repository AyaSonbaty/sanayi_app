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

  @override
  String get wkRetry => 'إعادة المحاولة';

  @override
  String get wkOffline =>
      'لا يوجد اتصال بالإنترنت. يرجى التحقق من الاتصال والمحاولة مرة أخرى.';

  @override
  String get wkErrFileTooLarge => 'حجم الملف يتجاوز 5 ميجابايت. يلزم ملف أصغر.';

  @override
  String get wkErrFileType =>
      'الملف غير صالح. الصيغ المسموحة: JPG أو PNG أو PDF.';

  @override
  String get wkErrLocked => 'الملف قيد المراجعة حاليًا ولا يمكن تعديله.';

  @override
  String get wkErrIncomplete =>
      'بيانات الملف غير مكتملة. يرجى استكمالها قبل الإرسال.';

  @override
  String get wkErrInvalidState =>
      'حالة الملف تغيّرت. يرجى تحديث الصفحة والمحاولة مرة أخرى.';

  @override
  String get wkErrNotFound => 'العنصر المطلوب غير موجود.';

  @override
  String get relToday => 'اليوم';

  @override
  String get relYesterday => 'أمس';

  @override
  String get relTwoDays => 'قبل يومين';

  @override
  String relFewDays(int n) {
    return 'قبل $n أيام';
  }

  @override
  String relManyDays(int n) {
    return 'قبل $n يومًا';
  }

  @override
  String get wkNavDashboard => 'لوحة التحكم';

  @override
  String get wkNavRequests => 'الطلبات';

  @override
  String get wkNavNotifications => 'الإشعارات';

  @override
  String get wkNavAccount => 'حسابي';

  @override
  String get accRoleWorker => 'صنايعي';

  @override
  String get accRoleAdmin => 'إدارة';

  @override
  String get accRoleCustomer => 'عميل';

  @override
  String get stubBody => 'هذه الشاشة تُبنى في مرحلة لاحقة من المشروع.';

  @override
  String get onbTitle => 'إنشاء ملف الصنايعي';

  @override
  String onbStepOf(int n, int total, String title) {
    return 'الخطوة $n من $total · $title';
  }

  @override
  String get onbStep1Title => 'البيانات الأساسية';

  @override
  String get onbStep2Title => 'التخصص';

  @override
  String get onbStep3Title => 'مناطق الخدمة';

  @override
  String get onbStep4Title => 'وثائق التوثيق';

  @override
  String get onbStep5Title => 'المراجعة والإرسال';

  @override
  String get onbPrev => 'السابق';

  @override
  String get onbNext => 'التالي';

  @override
  String get onbStep1Subtitle => 'هذه البيانات تظهر للعملاء في صفحتك.';

  @override
  String get onbAddPhoto => 'إضافة صورة شخصية';

  @override
  String get onbNameLabel => 'الاسم الظاهر';

  @override
  String get onbNameHint => 'مثال: محمود الشيمي';

  @override
  String get onbNameHelper => 'يظهر للعملاء في بطاقتك';

  @override
  String get onbBioLabel => 'نبذة مختصرة';

  @override
  String get onbBioHint => 'جملة أو جملتان عن الخبرة';

  @override
  String get onbBioHelper => 'اختياري: جملة أو جملتان عن الخبرة';

  @override
  String get onbYearsLabel => 'سنوات الخبرة';

  @override
  String get onbYearsHelper => 'تظهر في ملفك للعملاء';

  @override
  String get onbYearsZero => 'أقل من سنة';

  @override
  String get onbYearsOne => 'سنة';

  @override
  String get onbYearsTwo => 'سنتان';

  @override
  String onbYearsFew(int n) {
    return '$n سنوات';
  }

  @override
  String onbYearsMany(int n) {
    return '$n سنة';
  }

  @override
  String get onbPhoneLabel => 'رقم الهاتف';

  @override
  String get onbPhoneHelper => 'يظهر للعميل بعد قبول الطلب فقط';

  @override
  String get onbPriceLabel => 'السعر يبدأ من (ج.م)';

  @override
  String get onbPriceHelper => 'السعر المعروض «يبدأ من» وقد يختلف بعد المعاينة';

  @override
  String get onbErrFixFields => 'يلزم استكمال الحقول الموضحة قبل المتابعة.';

  @override
  String get onbErrNameRequired => 'الاسم مطلوب';

  @override
  String get onbErrNameLong => 'الاسم يجب ألا يزيد على 100 حرف';

  @override
  String get onbErrPhone => 'رقم الهاتف يجب أن يكون 11 رقمًا';

  @override
  String get onbErrPrice => 'يلزم إدخال سعر أكبر من 0';

  @override
  String get onbErrPriceMax => 'السعر يجب ألا يزيد على 100000 ج.م';

  @override
  String get onbCategoriesBody =>
      'اختر التخصص الذي تعمل فيه. يظهر في ملفك وفي نتائج البحث.';

  @override
  String get onbCategoriesError => 'يلزم اختيار تخصص للمتابعة.';

  @override
  String get onbAreasBody =>
      'اختيار المناطق التي يمكن الوصول إليها لتنفيذ الطلبات.';

  @override
  String get onbAreasNone => 'لم يتم اختيار أي منطقة';

  @override
  String get onbAreasOne => 'تم اختيار منطقة واحدة';

  @override
  String get onbAreasTwo => 'تم اختيار منطقتين';

  @override
  String onbAreasFew(int n) {
    return 'تم اختيار $n مناطق';
  }

  @override
  String onbAreasMany(int n) {
    return 'تم اختيار $n منطقة';
  }

  @override
  String get onbAreasError => 'يلزم اختيار منطقة واحدة على الأقل.';

  @override
  String get onbDocsBody => 'رفع صورة واضحة من البطاقة الشخصية من الوجهين.';

  @override
  String get onbDocsPrivacy => 'تُستخدم الوثائق للتحقق فقط ولا تظهر للعملاء.';

  @override
  String get onbDocsRequired => 'يلزم رفع وجهي البطاقة الشخصية للمتابعة.';

  @override
  String get onbReviewBody =>
      'مراجعة البيانات قبل الإرسال. يمكن التعديل من أي بطاقة.';

  @override
  String get onbReviewBasic => 'البيانات الأساسية';

  @override
  String get onbReviewDocs => 'الوثائق';

  @override
  String onbSummaryName(String name, String years) {
    return '$name · خبرة $years';
  }

  @override
  String onbSummaryPrice(int price) {
    return 'السعر يبدأ من $price ج.م';
  }

  @override
  String onbSummaryPhone(String phone) {
    return 'الهاتف: $phone';
  }

  @override
  String get onbEdit => 'تعديل';

  @override
  String get onbReviewInfo =>
      'تتم مراجعة الملف قبل ظهوره للعملاء، وتصل النتيجة في الإشعارات.';

  @override
  String get onbConfirm => 'أؤكد أن البيانات والوثائق المرفوعة صحيحة';

  @override
  String get onbSubmit => 'إرسال للمراجعة';

  @override
  String get onbSubmitting => 'جارٍ الإرسال';

  @override
  String get onbSubmitOffline => 'لا يوجد اتصال بالإنترنت، تعذّر إرسال الملف.';

  @override
  String get dtIdFront => 'الوجه الأمامي للبطاقة الشخصية';

  @override
  String get dtIdBack => 'الوجه الخلفي للبطاقة الشخصية';

  @override
  String get dtProof => 'شهادة خبرة أو ما يثبت المهنة';

  @override
  String get dtIdFrontShort => 'البطاقة · الوجه الأمامي';

  @override
  String get dtIdBackShort => 'البطاقة · الوجه الخلفي';

  @override
  String get dtProofShort => 'إثبات المهنة';

  @override
  String get docRequired => 'مطلوب';

  @override
  String get docOptional => 'اختياري';

  @override
  String get docReupload => 'يلزم إعادة الرفع';

  @override
  String get docUpload => 'رفع الملف';

  @override
  String get docUploadHint => 'بحجم حتى 5 ميجابايت PDF أو PNG أو JPG';

  @override
  String docUploading(int percent) {
    return 'جارٍ الرفع $percent%';
  }

  @override
  String get docCancel => 'إلغاء';

  @override
  String get docUploaded => 'تم الرفع';

  @override
  String get docAccepted => 'مقبولة';

  @override
  String get docPreview => 'معاينة';

  @override
  String get docReplace => 'استبدال';

  @override
  String get docDelete => 'حذف';

  @override
  String get docPickAnother => 'اختيار ملف آخر';

  @override
  String get docMbUnit => 'ميجابايت';

  @override
  String get docDragHint => 'اسحب لتحريك الوثيقة';

  @override
  String get docZoomIn => 'تكبير';

  @override
  String get docZoomOut => 'تصغير';

  @override
  String get docFit => 'ملاءمة الشاشة';

  @override
  String get docPdfTitle => 'ملفات PDF لا تُعرض هنا';

  @override
  String get docPdfBody =>
      'معاينة ملفات PDF غير مدعومة في هذه النسخة. تُعرض الصور فقط.';

  @override
  String get docLoadFailedTitle => 'تعذّر تحميل الوثيقة';

  @override
  String get docLoadFailedBody => 'يرجى التحقق من الاتصال والمحاولة مرة أخرى.';

  @override
  String get vsChipDraft => 'مسودة';

  @override
  String get vsChipUnderReview => 'قيد المراجعة';

  @override
  String get vsChipApproved => 'موثّق';

  @override
  String get vsChipNeedsCorrection => 'يلزم تعديل';

  @override
  String get vsChipRejected => 'مرفوض';

  @override
  String get vsTitle => 'حالة التوثيق';

  @override
  String get vsUnderReviewTitle => 'الملف قيد المراجعة';

  @override
  String get vsUnderReviewBody =>
      'تراجع الإدارة البيانات والوثائق قبل ظهور الملف للعملاء. تصل النتيجة في الإشعارات، ويبدأ استقبال الطلبات بعد التوثيق.';

  @override
  String get vsApprovedTitle => 'تم توثيق الملف';

  @override
  String get vsApprovedBody =>
      'أصبح الملف ظاهرًا للعملاء مع شارة «صنايعي موثّق». يمكن الآن استقبال الطلبات.';

  @override
  String get vsCorrectionTitle => 'يلزم تعديل بعض الوثائق';

  @override
  String get vsCorrectionBody =>
      'راجعت الإدارة الملف ويلزم تعديل بسيط قبل التوثيق. التعديل المطلوب موضح أدناه.';

  @override
  String get vsRejectedTitle => 'لم يتم توثيق الملف';

  @override
  String get vsRejectedBody =>
      'تعذّر توثيق الملف هذه المرة، والسبب موضح أدناه. يمكن تقديم طلب جديد بعد معالجة السبب.';

  @override
  String get vsSubmittedAt => 'تاريخ الإرسال';

  @override
  String get vsLastUpdate => 'آخر تحديث';

  @override
  String get vsDocuments => 'الوثائق';

  @override
  String get vsDocsIds => 'البطاقة الشخصية · الوجهان';

  @override
  String get vsDocsIdsProof => 'البطاقة الشخصية · الوجهان · شهادة خبرة';

  @override
  String get vsReceived => 'تم الاستلام';

  @override
  String get vsAdminNotes => 'ملاحظات الإدارة';

  @override
  String get vsRejectionReason => 'سبب الرفض';

  @override
  String get vsEditDocs => 'تعديل الوثائق';

  @override
  String get vsNewRequest => 'تقديم طلب جديد';

  @override
  String get vsGoToDashboard => 'الذهاب إلى لوحة التحكم';

  @override
  String get vsBackToDashboard => 'العودة إلى لوحة التحكم';

  @override
  String get rsTitle => 'تعديل الوثائق';

  @override
  String get rsAcceptedInfo => 'الوثائق المقبولة لا تحتاج إلى إعادة رفع.';

  @override
  String get rsSubmit => 'إعادة الإرسال للمراجعة';

  @override
  String wdGreeting(String name) {
    return 'مرحبًا، $name';
  }

  @override
  String get wdVerifiedBadge => 'صنايعي موثّق';

  @override
  String get wdNewRequests => 'طلبات جديدة';

  @override
  String get wdAcceptedRequests => 'طلبات مقبولة';

  @override
  String get wdInProgressRequests => 'قيد التنفيذ';

  @override
  String get wdCompletedRequests => 'مكتملة';

  @override
  String get wdLimitedBody =>
      'استقبال الطلبات يبدأ بعد توثيق الملف. يمكن الاطلاع على لوحة التحكم.';

  @override
  String get wdEmptyTitle => 'لا توجد طلبات حاليًا';

  @override
  String get wdEmptyBody => 'تظهر طلبات العملاء الجديدة هنا بعد توثيق الملف.';

  @override
  String get wdEmptyBodyApproved =>
      'تظهر طلبات العملاء الجديدة هنا فور وصولها.';

  @override
  String get wdViewStatus => 'عرض حالة التوثيق';

  @override
  String get adLoginTitle => 'دخول الإدارة';

  @override
  String get adLoginBody => 'هذه الصفحة مخصصة لفريق إدارة صنايعي.';

  @override
  String get adLoginEmailLabel => 'البريد الإلكتروني';

  @override
  String get adLoginEmailHelper => 'البريد المسجل لدى الإدارة';

  @override
  String get adLoginPasswordLabel => 'كلمة المرور';

  @override
  String get adLoginPasswordHelper => 'كلمة المرور حساسة لحالة الأحرف';

  @override
  String get adLoginButton => 'دخول';

  @override
  String get adLoginFooter =>
      'للاستخدام الداخلي فقط. لا يوجد إنشاء حساب للإدارة.';

  @override
  String get adLoginEmailError => 'يلزم إدخال بريد إلكتروني صحيح';

  @override
  String get adLoginPasswordError => 'كلمة المرور مطلوبة';

  @override
  String get adLoginInvalid => 'البريد الإلكتروني أو كلمة المرور غير صحيحة.';

  @override
  String get adShowPassword => 'إظهار كلمة المرور';

  @override
  String get adHidePassword => 'إخفاء كلمة المرور';

  @override
  String get adNavVerification => 'التوثيق';

  @override
  String get adNavCategories => 'التصنيفات';

  @override
  String get adDashboardTitle => 'لوحة الإدارة';

  @override
  String get adStatPending => 'طلبات توثيق جديدة';

  @override
  String get adStatApproved => 'صنايعية موثّقون';

  @override
  String get adStatCategories => 'تصنيفات نشطة';

  @override
  String get adStatBookings => 'حجوزات هذا الشهر';

  @override
  String get adAwaitingReview => 'بانتظار المراجعة';

  @override
  String get adViewAll => 'عرض الكل';

  @override
  String get adEmptyTitle => 'لا توجد طلبات توثيق';

  @override
  String get adEmptyBody =>
      'لا توجد ملفات بانتظار المراجعة الآن. تظهر الطلبات الجديدة هنا فور إرسالها.';

  @override
  String get adRefreshList => 'تحديث القائمة';

  @override
  String adManageCategories(int n) {
    return 'إدارة التصنيفات · $n تصنيفات';
  }

  @override
  String get adQueueEmptyTitle => 'لا توجد ملفات بانتظار المراجعة';

  @override
  String get adQueueEmptyBody =>
      'تظهر الملفات الجديدة هنا فور إرسالها من الصنايعية.';

  @override
  String get adQueueEmptyOther => 'لا توجد ملفات في هذه القائمة';

  @override
  String get adSearchHint => 'البحث باسم الصنايعي';

  @override
  String get adChipReviewed => 'تمت المراجعة';

  @override
  String get adActionFailed =>
      'تعذّر تنفيذ الإجراء. يرجى التحقق من الاتصال والمحاولة مرة أخرى.';

  @override
  String adWhenSubmitted(String when) {
    return 'أرسل $when';
  }

  @override
  String adWhenCorrection(String when) {
    return 'طلب التعديل $when';
  }

  @override
  String adWhenApproved(String when) {
    return 'تم التوثيق $when';
  }

  @override
  String adWhenRejected(String when) {
    return 'تم الرفض $when';
  }

  @override
  String get adReviewTitle => 'مراجعة الملف';

  @override
  String get adBio => 'نبذة';

  @override
  String adDocsCount(int n) {
    return '$n وثائق';
  }

  @override
  String get adViewDoc => 'عرض';

  @override
  String get adDocPending => 'بانتظار المراجعة';

  @override
  String get adApproveAction => 'توثيق الصنايعي';

  @override
  String get adCorrectionAction => 'طلب تعديل';

  @override
  String get adRejectAction => 'رفض الملف';

  @override
  String get adApproveTitle => 'توثيق الملف؟';

  @override
  String adApproveBody(String name) {
    return 'سيظهر ملف $name في نتائج البحث، وتصل إليه الطلبات الجديدة.';
  }

  @override
  String get adApprove => 'توثيق';

  @override
  String adApprovedViewOnly(String date) {
    return 'تم توثيق هذا الملف في $date. هذه الصفحة للعرض فقط.';
  }

  @override
  String get adReviewedViewOnly =>
      'تمت مراجعة هذا الملف. هذه الصفحة للعرض فقط.';

  @override
  String get adBackToQueue => 'العودة إلى التوثيق';

  @override
  String get adActionDone => 'تم تنفيذ الإجراء.';

  @override
  String get adAlreadyDecided => 'تمت مراجعة هذا الملف بالفعل.';

  @override
  String get adCancel => 'إلغاء';

  @override
  String get adCorrectionTitle => 'طلب تعديل الوثائق';

  @override
  String get adCorrectionBody =>
      'تصل الملاحظة إلى الصنايعي ليعدّل الوثائق ويعيد الإرسال.';

  @override
  String get adCorrectionDocs => 'الوثائق المطلوب إعادة رفعها';

  @override
  String get adCorrectionDocsError => 'يلزم اختيار وثيقة واحدة على الأقل.';

  @override
  String get adCorrectionNoteLabel => 'ما المطلوب تعديله؟';

  @override
  String get adCorrectionNoteHint => 'اكتب الملاحظة هنا';

  @override
  String get adCorrectionNoteError => 'يلزم كتابة ملاحظة للصنايعي.';

  @override
  String get adCorrectionSend => 'إرسال الطلب';

  @override
  String get adRejectTitle => 'سبب رفض الملف';

  @override
  String get adRejectBody =>
      'يصل السبب إلى الصنايعي ولا يمكن تغييره بعد الإرسال.';

  @override
  String get adRejectReason1 => 'تعذّر مطابقة الاسم مع البطاقة الشخصية';

  @override
  String get adRejectReason2 => 'البطاقة الشخصية غير صالحة أو منتهية';

  @override
  String get adRejectReason3 => 'بيانات الملف غير صحيحة';

  @override
  String get adRejectReasonOther => 'أخرى';

  @override
  String get adRejectChoiceError => 'يلزم اختيار سبب للمتابعة.';

  @override
  String get adRejectDetailsLabel => 'تفاصيل السبب';

  @override
  String get adRejectDetailsHint => 'اكتب سبب الرفض هنا';

  @override
  String get adRejectDetailsError => 'يلزم كتابة سبب الرفض.';

  @override
  String get adRejectConfirm => 'تأكيد الرفض';

  @override
  String get beWorkerNotAvailable => 'هذا الصنايعي غير متاح حاليًا.';

  @override
  String get beInvalidTransition => 'تغيّرت حالة الحجز. تم تحديث الصفحة.';

  @override
  String get beForbidden => 'لا تملك صلاحية تنفيذ هذا الإجراء.';

  @override
  String get bkListTitle => 'حجوزاتي';

  @override
  String get bkTabActive => 'نشطة';

  @override
  String get bkTabCompleted => 'مكتملة';

  @override
  String get bkTabClosed => 'ملغاة ومرفوضة';

  @override
  String get bkEmptyTitle => 'لا توجد حجوزات بعد';

  @override
  String get bkEmptyBody => 'عندما تطلب خدمة من صنايعي ستظهر هنا مع حالتها.';

  @override
  String get bkExplore => 'استكشف الصنايعية';

  @override
  String get bkViewDetails => 'عرض التفاصيل';

  @override
  String bkAreaPendingCustomer(String area) {
    return '$area · العنوان الكامل يظهر بعد القبول';
  }

  @override
  String bkAreaPendingWorker(String area) {
    return '$area · العنوان والهاتف يظهران بعد القبول';
  }

  @override
  String bkAreaDetails(String area) {
    return '$area · العنوان الكامل في التفاصيل';
  }

  @override
  String get bkStatusPending => 'قيد الانتظار';

  @override
  String get bkStatusAccepted => 'مقبول';

  @override
  String get bkStatusInProgress => 'جارٍ التنفيذ';

  @override
  String get bkStatusCompleted => 'مكتمل';

  @override
  String get bkStatusRejected => 'مرفوض';

  @override
  String get bkStatusCancelled => 'ملغي';

  @override
  String get bkDatePending => 'الموعد المطلوب (غير مؤكد)';

  @override
  String get bkDateConfirmed => 'الموعد المؤكد';

  @override
  String get bkDateStarted => 'بدأ التنفيذ';

  @override
  String get bkDateDone => 'تاريخ التنفيذ';

  @override
  String get bkDateRequested => 'الموعد المطلوب';

  @override
  String get bkDetailTitleCustomer => 'تفاصيل الحجز';

  @override
  String get bkDetailTitleWorker => 'تفاصيل الطلب';

  @override
  String get bkMsgPendingC =>
      'بانتظار رد الصنايعي. الموعد المطلوب غير مؤكد حتى يقبل الطلب.';

  @override
  String get bkMsgAcceptedC =>
      'تم قبول طلبك. الموعد مؤكد، ورقم هاتف الصنايعي ظاهر أدناه.';

  @override
  String get bkMsgInProgressC =>
      'بدأ التنفيذ. لا يمكن إلغاء الحجز الآن، ويمكن الإبلاغ عن مشكلة.';

  @override
  String get bkMsgCompletedC => 'اكتمل الحجز. يمكن تقييم الصنايعي مرة واحدة.';

  @override
  String get bkMsgRejectedC => 'رفض الصنايعي الطلب. هذه الصفحة للعرض فقط.';

  @override
  String get bkMsgCancelledC => 'أُلغي الحجز. هذه الصفحة للعرض فقط.';

  @override
  String get bkMsgPendingW => 'طلب جديد من العميل. الرد مطلوب لتأكيد الموعد.';

  @override
  String get bkMsgAcceptedW =>
      'تم قبول الطلب. بيانات التواصل والعنوان ظاهرة الآن.';

  @override
  String get bkMsgInProgressW =>
      'بدأ التنفيذ. يمكن تأكيد إتمام العمل بعد الانتهاء.';

  @override
  String get bkMsgCompletedW => 'تم إتمام الطلب. هذه الصفحة للعرض فقط.';

  @override
  String get bkMsgRejectedW => 'رفض الصنايعي الطلب.';

  @override
  String get bkMsgCancelledW => 'أُلغي الطلب. هذه الصفحة للعرض فقط.';

  @override
  String get bkRowWorker => 'الصنايعي';

  @override
  String get bkRowCustomer => 'العميل';

  @override
  String get bkRowArea => 'المنطقة';

  @override
  String get bkRowPrice => 'السعر';

  @override
  String get bkRowAddress => 'العنوان';

  @override
  String get bkRowPhoneWorker => 'رقم هاتف الصنايعي';

  @override
  String get bkRowPhoneCustomer => 'الهاتف';

  @override
  String get bkPhoneLockedPending => 'يظهر بعد قبول الطلب';

  @override
  String get bkContactHidden => 'بيانات التواصل غير متاحة لهذا الحجز.';

  @override
  String get bkWorkerLockNote =>
      'العنوان الكامل ورقم الهاتف يظهران بعد قبول الطلب.';

  @override
  String get bkBoxDescription => 'وصف المشكلة';

  @override
  String get bkBoxCustomerDescription => 'وصف العميل';

  @override
  String get bkBoxRejectReasonCustomer => 'سبب الرفض · الصنايعي';

  @override
  String get bkBoxRejectReasonWorker => 'سبب الرفض';

  @override
  String bkBoxCancelReason(String who) {
    return 'سبب الإلغاء · $who';
  }

  @override
  String get bkBoxReviewCustomer => 'تقييمك';

  @override
  String get bkBoxReviewWorker => 'تقييم العميل';

  @override
  String get bkRoleCustomer => 'العميل';

  @override
  String get bkRoleWorker => 'الصنايعي';

  @override
  String get bkTimelineCustomer => 'مسار الحجز';

  @override
  String get bkTimelineWorker => 'مسار الطلب';

  @override
  String get bkEvCreatedCustomer => 'طلب الحجز';

  @override
  String get bkEvCreatedWorker => 'تم استلام الطلب';

  @override
  String get bkEvAcceptedCustomer => 'قبول الطلب';

  @override
  String get bkEvAcceptedWorker => 'تم قبول الطلب';

  @override
  String get bkEvRejectedCustomer => 'رفض الطلب';

  @override
  String get bkEvRejectedWorker => 'تم رفض الطلب';

  @override
  String get bkEvCancelledCustomer => 'إلغاء الحجز';

  @override
  String get bkEvCancelledWorker => 'تم إلغاء الطلب';

  @override
  String get bkEvStarted => 'بدأ التنفيذ';

  @override
  String get bkEvCompletedCustomer => 'اكتمل الحجز';

  @override
  String get bkEvCompletedWorker => 'تم إتمام العمل';

  @override
  String bkEvReason(String note) {
    return 'السبب: $note';
  }

  @override
  String get bkAcceptRequest => 'قبول الطلب';

  @override
  String get bkRejectRequest => 'رفض الطلب';

  @override
  String get bkStartWork => 'بدء التنفيذ';

  @override
  String get bkCompleteWork => 'تأكيد إتمام العمل';

  @override
  String get bkCancelRequest => 'إلغاء الطلب';

  @override
  String get bkCancelRequestWorker => 'إلغاء الطلب';

  @override
  String get bkCancelBooking => 'إلغاء الحجز';

  @override
  String get bkReportProblem => 'الإبلاغ عن مشكلة';

  @override
  String get bkRateWorker => 'تقييم الصنايعي';

  @override
  String get bkFindAnother => 'البحث عن صنايعي آخر';

  @override
  String get bkNoCancelNote => 'لا يمكن إلغاء الحجز بعد بدء التنفيذ.';

  @override
  String get bkWorking => 'جارٍ المعالجة';

  @override
  String get bkBack => 'رجوع';

  @override
  String get bkDoneAccepted => 'تم قبول الطلب. ظهرت بيانات التواصل والعنوان.';

  @override
  String get bkDoneRejected => 'تم رفض الطلب.';

  @override
  String get bkDoneStarted => 'بدأ التنفيذ.';

  @override
  String get bkDoneCompleted => 'تم تأكيد إتمام العمل.';

  @override
  String get bkDoneCancelled => 'تم الإلغاء.';

  @override
  String get bkCancelPendingTitle => 'إلغاء الطلب؟';

  @override
  String get bkCancelPendingBody =>
      'سيُبلَّغ الصنايعي بإلغاء طلبك. لا يمكن التراجع عن هذا الإجراء.';

  @override
  String get bkCompleteTitle => 'تأكيد إتمام العمل؟';

  @override
  String get bkCompleteBody =>
      'سيصل إشعار للعميل بإتمام الطلب، ولا يمكن التعديل بعد التأكيد.';

  @override
  String get bkCompleteConfirm => 'تأكيد الإتمام';

  @override
  String get bkCustomerCancelTitle => 'سبب الإلغاء';

  @override
  String get bkCustomerCancelBody =>
      'اختيار السبب مطلوب لإتمام الإلغاء، وسيظهر للصنايعي.';

  @override
  String get bkCustomerCancelReason1 => 'تغيّر الموعد المناسب';

  @override
  String get bkCustomerCancelReason2 => 'وجدت صنايعي آخر';

  @override
  String get bkCustomerCancelReason3 => 'لم تعد الخدمة مطلوبة';

  @override
  String get bkCancelChoiceError => 'اختيار السبب مطلوب لإتمام الإلغاء.';

  @override
  String get bkCancelConfirm => 'تأكيد الإلغاء';

  @override
  String get bkWorkerCancelTitle => 'سبب إلغاء الطلب';

  @override
  String get bkWorkerCancelBody =>
      'سيصل السبب إلى العميل. الإلغاء بعد القبول يتطلب سببًا.';

  @override
  String get bkWorkerCancelReason1 => 'ظرف طارئ';

  @override
  String get bkWorkerCancelReason2 => 'تعذر الوصول إلى العنوان';

  @override
  String get bkWorkerCancelReason3 => 'تغيّر نطاق العمل المطلوب';

  @override
  String get bkRejectTitle => 'سبب رفض الطلب';

  @override
  String get bkRejectBody => 'يظهر السبب للعميل. اختيار سبب واحد مطلوب.';

  @override
  String get bkRejectReason1 => 'لا يمكن الوصول إلى هذه المنطقة';

  @override
  String get bkRejectReason2 => 'الموعد المطلوب غير مناسب';

  @override
  String get bkRejectReason3 => 'الخدمة خارج التخصص';

  @override
  String get bkRejectChoiceError => 'اختيار سبب واحد مطلوب.';

  @override
  String get bkRejectConfirm => 'تأكيد الرفض';

  @override
  String get bkRejectOtherError => 'يلزم كتابة السبب للمتابعة.';

  @override
  String get bkReasonOther => 'سبب آخر';

  @override
  String get bkReasonOtherShort => 'أخرى';

  @override
  String get bkReasonOtherHint => 'كتابة السبب هنا';

  @override
  String get bkReasonOtherError => 'كتابة السبب مطلوبة.';

  @override
  String get rpTitle => 'الإبلاغ عن مشكلة';

  @override
  String get rpInfo =>
      'لا يمكن إلغاء الطلب بعد التنفيذ. يمكن إرسال بلاغ إلى الإدارة.';

  @override
  String get rpReasonTitle => 'سبب البلاغ';

  @override
  String get rpReasonOther => 'أخرى';

  @override
  String get rpWorkerReason1 => 'العميل لا يرد';

  @override
  String get rpWorkerReason2 => 'العنوان غير صحيح';

  @override
  String get rpWorkerReason3 => 'الطلب مختلف عن الوصف';

  @override
  String get rpCustomerReason1 => 'الصنايعي لا يرد';

  @override
  String get rpCustomerReason2 => 'العمل مختلف عن المتفق عليه';

  @override
  String get rpCustomerReason3 => 'سلوك غير لائق';

  @override
  String get rpChoiceError => 'اختر سببًا للمتابعة.';

  @override
  String get rpDetailsLabel => 'تفاصيل المشكلة';

  @override
  String get rpDetailsHelper => 'يلزم وصف المشكلة بجملة واحدة على الأقل.';

  @override
  String get rpDetailsError => 'يلزم وصف المشكلة للمتابعة.';

  @override
  String get rpSend => 'إرسال البلاغ';

  @override
  String get rpSending => 'جارٍ إرسال البلاغ';

  @override
  String get rpSentSnack => 'تم إرسال البلاغ إلى الإدارة.';

  @override
  String get rqTitle => 'الطلبات';

  @override
  String get rqTabNew => 'طلبات جديدة';

  @override
  String get rqTabAccepted => 'مقبولة';

  @override
  String get rqTabInProgress => 'جارية';

  @override
  String get rqTabDone => 'مكتملة';

  @override
  String get rqEmptyNewTitle => 'لا توجد طلبات جديدة';

  @override
  String get rqEmptyNewBody => 'تظهر طلبات العملاء الجدد هنا فور وصولها.';

  @override
  String get rqEmptyAcceptedTitle => 'لا توجد طلبات مقبولة';

  @override
  String get rqEmptyAcceptedBody =>
      'الطلبات التي تقبلها تظهر هنا حتى تبدأ تنفيذها.';

  @override
  String get rqEmptyProgressTitle => 'لا توجد طلبات جارية';

  @override
  String get rqEmptyProgressBody => 'الطلبات التي تبدأ تنفيذها تظهر هنا.';

  @override
  String get rqEmptyDoneTitle => 'لا توجد طلبات مكتملة';

  @override
  String get rqEmptyDoneBody => 'الطلبات التي تُتمّها تظهر هنا.';

  @override
  String get rqRefreshList => 'تحديث القائمة';

  @override
  String get cnHome => 'الرئيسية';

  @override
  String get cnBookings => 'حجوزاتي';

  @override
  String get cnNotifications => 'الإشعارات';

  @override
  String get cnAccount => 'حسابي';

  @override
  String get contactCall => 'اتصال';

  @override
  String get contactWhatsapp => 'واتساب';

  @override
  String get contactOpenFailed => 'تعذّر فتح التطبيق على هذا الجهاز.';

  @override
  String get pagedLoadingMore => 'جارٍ تحميل المزيد';

  @override
  String get pagedStale => 'تعذّر تحديث البيانات. المعروض قد لا يكون محدّثًا.';

  @override
  String custGreeting(String name) {
    return 'مرحبًا، $name';
  }

  @override
  String get custGreetingSub => 'ما الخدمة التي تحتاجها اليوم؟';

  @override
  String get custSearchHint => 'البحث عن صنايعي أو خدمة';

  @override
  String get custHomeOffline =>
      'لا يوجد اتصال بالإنترنت. بعض البيانات قد لا تكون محدّثة.';

  @override
  String get custActiveBooking => 'حجزك النشط';

  @override
  String get custCategoriesTitle => 'التصنيفات';

  @override
  String get custTopRated => 'الأعلى تقييمًا';

  @override
  String get custShowAll => 'عرض الكل';

  @override
  String get custVerifiedWorker => 'صنايعي موثّق';

  @override
  String get custViewProfile => 'عرض الملف';

  @override
  String custPriceFrom(int price) {
    return 'يبدأ من $price ج.م';
  }

  @override
  String get custPriceNote => 'السعر النهائي يُتفق عليه مباشرة بين الطرفين.';

  @override
  String get custNoRatingsYet => 'لا توجد تقييمات بعد';

  @override
  String custRatingCount(int count) {
    return '($count تقييم)';
  }

  @override
  String get custSearchTitle => 'البحث عن صنايعي';

  @override
  String get custSearchLabel => 'البحث';

  @override
  String get custSearchClear => 'مسح البحث';

  @override
  String get custSearchTooShort => 'يلزم حرفان على الأقل للبحث.';

  @override
  String get custChipCategory => 'التخصص';

  @override
  String get custChipArea => 'المنطقة';

  @override
  String get custChipRating => 'أدنى تقييم';

  @override
  String get custAllCategories => 'كل التخصصات';

  @override
  String get custAllAreas => 'كل المناطق';

  @override
  String get custResultsOne => 'صنايعي واحد في دمياط';

  @override
  String get custResultsTwo => 'صنايعيان في دمياط';

  @override
  String custResultsFew(int count) {
    return '$count صنايعية في دمياط';
  }

  @override
  String custResultsMany(int count) {
    return '$count صنايعي في دمياط';
  }

  @override
  String get custEmptyTitle => 'لا توجد نتائج مطابقة';

  @override
  String get custEmptyBody =>
      'يمكن تغيير التخصص أو اختيار منطقة أخرى في دمياط.';

  @override
  String get custClearFilters => 'مسح الفلاتر';

  @override
  String get custFilterTitle => 'التصفية والترتيب';

  @override
  String get custSortBy => 'الترتيب حسب';

  @override
  String get custSortRating => 'الأعلى تقييمًا';

  @override
  String get custSortPrice => 'الأقل سعرًا';

  @override
  String get custSortName => 'الاسم (أ - ي)';

  @override
  String get custFilterArea => 'المنطقة';

  @override
  String get custFilterMinRating => 'أدنى تقييم';

  @override
  String get custMinRatingAny => 'أي تقييم';

  @override
  String get custMinRating3 => '3 فأكثر';

  @override
  String get custMinRating4 => '4 فأكثر';

  @override
  String get custFilterApply => 'تطبيق';

  @override
  String get custFilterClear => 'مسح الكل';

  @override
  String get custProfileTitle => 'ملف الصنايعي';

  @override
  String get custSectionCategories => 'التخصصات';

  @override
  String get custSectionAreas => 'مناطق الخدمة';

  @override
  String get custSectionBio => 'نبذة';

  @override
  String get custYearsLabel => 'سنوات الخبرة';

  @override
  String get custYearsNone => 'أقل من سنة';

  @override
  String get custYearsOne => 'سنة واحدة';

  @override
  String get custYearsTwo => 'سنتان';

  @override
  String custYearsFew(int count) {
    return '$count سنوات';
  }

  @override
  String custYearsMany(int count) {
    return '$count سنة';
  }

  @override
  String get custLockNote =>
      'رقم الهاتف والعنوان يظهران للطرفين بعد قبول الطلب فقط.';

  @override
  String custReviewsTitle(int count) {
    return 'التقييمات ($count)';
  }

  @override
  String get custShowAllReviews => 'عرض كل التقييمات';

  @override
  String get custAllReviewsTitle => 'كل التقييمات';

  @override
  String get custNoReviewsTitle => 'لا توجد تقييمات بعد';

  @override
  String get custNoReviewsBody => 'تظهر التقييمات هنا بعد إتمام الحجوزات.';

  @override
  String get custRequestService => 'طلب الخدمة';

  @override
  String get nbTitle => 'طلب الخدمة';

  @override
  String get nbInfo =>
      'هذا طلب وليس حجزًا مؤكدًا. الموعد لا يُعتمد حتى يقبله الصنايعي، والسعر النهائي يتفق عليه مباشرة.';

  @override
  String get nbFieldCategory => 'التخصص';

  @override
  String get nbFieldDate => 'التاريخ';

  @override
  String get nbDateHelper => 'اختيار تاريخ من اليوم فصاعدًا';

  @override
  String get nbFieldTime => 'الوقت المطلوب';

  @override
  String get nbTimeHelper => 'الوقت مطلوب وغير مؤكد';

  @override
  String get nbFieldArea => 'المنطقة';

  @override
  String get nbFieldAddress => 'العنوان';

  @override
  String get nbAddressHelper => 'يظهر للصنايعي بعد قبول الطلب فقط';

  @override
  String get nbFieldDescription => 'وصف المشكلة';

  @override
  String get nbDescriptionHint => 'وصف المشكلة بالتفصيل';

  @override
  String get nbDescriptionHelper => 'تفاصيل تفيد الصنايعي في التحضير';

  @override
  String get nbToday => 'اليوم';

  @override
  String get nbTomorrow => 'غدًا';

  @override
  String get nbPickDateFirst => 'اختر التاريخ أولًا.';

  @override
  String get nbNoTimesToday => 'لا توجد أوقات متاحة اليوم. اختر يومًا آخر.';

  @override
  String get nbErrCategory => 'اختيار التخصص مطلوب.';

  @override
  String get nbErrArea => 'اختيار المنطقة مطلوب.';

  @override
  String get nbErrDateRequired => 'اختيار التاريخ مطلوب.';

  @override
  String get nbErrDatePast => 'لا يمكن اختيار تاريخ في الماضي.';

  @override
  String get nbErrTimeRequired => 'اختيار الوقت مطلوب.';

  @override
  String get nbErrTimePast => 'اختر وقتًا لاحقًا من الآن.';

  @override
  String get nbErrAddress => 'العنوان مطلوب.';

  @override
  String get nbErrDescription => 'وصف المشكلة مطلوب.';

  @override
  String get nbSummaryTitle => 'ملخص الطلب';

  @override
  String get nbSend => 'إرسال الطلب';

  @override
  String get nbSending => 'جارٍ إرسال الطلب';

  @override
  String get nbSentTitle => 'تم إرسال طلبك';

  @override
  String get nbSentBody =>
      'بانتظار رد الصنايعي. الموعد المطلوب غير مؤكد حتى يقبل الطلب.';

  @override
  String get nbSentNext => 'ماذا بعد؟';

  @override
  String get nbSentStep1 => 'يراجع الصنايعي الطلب ويقبله أو يرفضه.';

  @override
  String get nbSentStep2 => 'عند القبول يظهر رقم الهاتف والعنوان للطرفين.';

  @override
  String get nbSentStep3 => 'يُتفق على السعر النهائي والتفاصيل مباشرة.';

  @override
  String get nbSentViewBookings => 'عرض حجوزاتي';

  @override
  String get nbSentBackHome => 'العودة إلى الرئيسية';

  @override
  String get ntfTitle => 'الإشعارات';

  @override
  String get ntfMarkAllRead => 'تحديد الكل كمقروء';

  @override
  String get ntfGroupToday => 'اليوم';

  @override
  String get ntfGroupYesterday => 'أمس';

  @override
  String get ntfGroupOlder => 'الأقدم';

  @override
  String get ntfEmptyTitle => 'لا توجد إشعارات';

  @override
  String get ntfEmptyBody => 'تظهر هنا تحديثات حجوزاتك فور حدوثها.';

  @override
  String get ntfNow => 'الآن';

  @override
  String get ntfMinOne => 'منذ دقيقة';

  @override
  String get ntfMinTwo => 'منذ دقيقتين';

  @override
  String ntfMinFew(int count) {
    return 'منذ $count دقائق';
  }

  @override
  String ntfMinMany(int count) {
    return 'منذ $count دقيقة';
  }

  @override
  String get ntfHourOne => 'منذ ساعة';

  @override
  String get ntfHourTwo => 'منذ ساعتين';

  @override
  String ntfHourFew(int count) {
    return 'منذ $count ساعات';
  }

  @override
  String ntfHourMany(int count) {
    return 'منذ $count ساعة';
  }

  @override
  String ntfYesterdayAt(String time) {
    return 'أمس · $time';
  }

  @override
  String get rvTitle => 'تقييم الصنايعي';

  @override
  String get rvEditInfo => 'يمكن تعديل التقييم خلال 7 أيام.';

  @override
  String get rvLeftOne => 'المتبقي يوم واحد.';

  @override
  String get rvLeftTwo => 'المتبقي يومان.';

  @override
  String rvLeftMany(int days) {
    return 'المتبقي $days أيام.';
  }

  @override
  String get rvExpiredInfo =>
      'انتهت مهلة تعديل التقييم (7 أيام). تقييمك محفوظ للعرض فقط.';

  @override
  String get rvRateLabel => 'تقييم الخدمة';

  @override
  String get rvYourRating => 'تقييمك للخدمة';

  @override
  String rvOutOf(int n) {
    return '$n من 5';
  }

  @override
  String get rvRatingRequired => 'اختيار التقييم مطلوب.';

  @override
  String get rvCommentLabel => 'تعليق (اختياري)';

  @override
  String get rvCommentHint => 'مشاركة تجربة الخدمة تفيد غيرك';

  @override
  String rvCommentHelper(int max) {
    return 'لا يزيد التعليق عن $max حرف';
  }

  @override
  String get rvNote =>
      'التقييم مرة واحدة لكل حجز مكتمل، ويمكن تعديله خلال 7 أيام.';

  @override
  String get rvSend => 'إرسال التقييم';

  @override
  String get rvSending => 'جارٍ إرسال التقييم';

  @override
  String get rvSaveEdit => 'حفظ التعديل';

  @override
  String get rvSaving => 'جارٍ حفظ التعديل';

  @override
  String get rvEditSaved => 'تم حفظ التعديل';

  @override
  String get rvSentTitle => 'تم إرسال تقييمك';

  @override
  String get rvSentBody =>
      'شكرًا لمشاركة رأيك. يمكن تعديل التقييم خلال 7 أيام من إرساله.';

  @override
  String get rvBackToBooking => 'العودة إلى الحجز';

  @override
  String get rvViewAllBookings => 'عرض كل حجوزاتي';

  @override
  String get rvUnavailableTitle => 'التقييم غير متاح';

  @override
  String get rvUnavailableBody => 'يمكن تقييم الصنايعي بعد اكتمال الحجز فقط.';

  @override
  String get rvEditButton => 'تعديل التقييم';

  @override
  String get rvErrNotAllowed => 'لا يمكن تقييم هذا الحجز الآن.';

  @override
  String get rvErrAlreadyExists => 'تم تقييم هذا الحجز من قبل.';

  @override
  String get rvErrEditExpired => 'انتهت مهلة تعديل التقييم.';

  @override
  String get accVerificationRow => 'حالة التوثيق';

  @override
  String get accEditData => 'تعديل البيانات';

  @override
  String get accLanguage => 'اللغة';

  @override
  String get accChangePassword => 'تغيير كلمة المرور';

  @override
  String get accLogoutTitle => 'تسجيل الخروج؟';

  @override
  String get accLogoutBody =>
      'سنحتاج إلى تسجيل الدخول مرة أخرى للوصول إلى حسابك وحجوزاتك.';

  @override
  String get accLogoutCancel => 'إلغاء';

  @override
  String get acEditTitle => 'تعديل البيانات';

  @override
  String get acNameLabel => 'الاسم الكامل';

  @override
  String get acPhoneLabel => 'رقم الهاتف';

  @override
  String get acPhoneHelperCustomer => 'يظهر للصنايعي بعد قبول الطلب فقط.';

  @override
  String get acPhoneHelperWorker => 'يظهر للعميل بعد قبول الطلب فقط.';

  @override
  String get acAreaLabel => 'المنطقة';

  @override
  String get acEmailLabel => 'البريد الإلكتروني';

  @override
  String get acEmailHelper => 'لا يمكن تغيير البريد الإلكتروني من هنا.';

  @override
  String get acFixFields => 'يلزم استكمال الحقول الموضحة قبل المتابعة.';

  @override
  String get acErrName => 'الاسم مطلوب.';

  @override
  String get acErrPhone => 'رقم الهاتف يجب أن يكون 11 رقمًا.';

  @override
  String get acErrArea => 'اختر منطقة صحيحة.';

  @override
  String get acSave => 'حفظ التعديلات';

  @override
  String get acSaving => 'جارٍ الحفظ';

  @override
  String get acSaved => 'تم حفظ التعديلات';

  @override
  String get acCurrentPasswordLabel => 'كلمة المرور الحالية';

  @override
  String get acNewPasswordLabel => 'كلمة المرور الجديدة';

  @override
  String get acNewPasswordHelper => '8 أحرف على الأقل، وتشمل حرفًا ورقمًا.';

  @override
  String get acConfirmPasswordLabel => 'تأكيد كلمة المرور الجديدة';

  @override
  String get acChangePasswordButton => 'تغيير كلمة المرور';

  @override
  String get acChangingPassword => 'جارٍ تغيير كلمة المرور';

  @override
  String get acPasswordChanged => 'تم تغيير كلمة المرور';

  @override
  String get acErrCurrentRequired => 'كلمة المرور الحالية مطلوبة.';

  @override
  String get acErrCurrentWrong => 'كلمة المرور الحالية غير صحيحة.';

  @override
  String get acErrNewRequired => 'كلمة المرور الجديدة مطلوبة.';

  @override
  String get acErrNewShort => 'كلمة المرور الجديدة قصيرة: 8 أحرف على الأقل.';

  @override
  String get acErrNewWeak => 'يلزم أن تشمل كلمة المرور حرفًا ورقمًا.';

  @override
  String get acErrNewSame => 'يجب أن تختلف كلمة المرور الجديدة عن الحالية.';

  @override
  String get acErrMismatch => 'كلمتا المرور غير متطابقتين.';

  @override
  String get lgsSubtitle => 'اختيار لغة التطبيق.';

  @override
  String get lgsArabicSub => 'اللغة الافتراضية';

  @override
  String get lgsEnglishSub => 'الإنجليزية';

  @override
  String get lgsNoteCurrent => 'هذه هي اللغة الحالية.';

  @override
  String get lgsNoteToEnglish => 'سيتغير اتجاه التطبيق ولغته إلى الإنجليزية.';

  @override
  String get lgsNoteToArabic => 'سيتغير اتجاه التطبيق ولغته إلى العربية.';

  @override
  String get lgsApply => 'تطبيق';

  @override
  String get adCatCountOne => 'تصنيف واحد';

  @override
  String get adCatCountTwo => 'تصنيفان';

  @override
  String adCatCountFew(int n) {
    return '$n تصنيفات';
  }

  @override
  String adCatCountMany(int n) {
    return '$n تصنيفًا';
  }

  @override
  String adCatActiveOf(int active, int total) {
    return '$active مفعّلة من $total';
  }

  @override
  String get adCatActive => 'نشط · يظهر للعملاء';

  @override
  String get adCatInactive => 'غير نشط · مخفي عن العملاء';

  @override
  String adCatToggleLabel(String name) {
    return 'تفعيل تصنيف $name';
  }

  @override
  String get adCatEditTooltip => 'تعديل';

  @override
  String get adCatAdd => 'إضافة تصنيف';

  @override
  String get adCatOffline =>
      'لا يوجد اتصال بالإنترنت. لا يمكن تغيير التصنيفات الآن.';

  @override
  String get adCatLoadErrorTitle => 'تعذّر تحميل التصنيفات';

  @override
  String get adCatLoadErrorBody => 'يرجى التحقق من الاتصال والمحاولة مرة أخرى.';

  @override
  String get adCatSaveFailed => 'تعذّر حفظ التغيير. يرجى المحاولة مرة أخرى.';

  @override
  String get adCatSheetAddTitle => 'إضافة تصنيف';

  @override
  String get adCatSheetEditTitle => 'تعديل التصنيف';

  @override
  String get adCatNameLabel => 'اسم التصنيف';

  @override
  String get adCatNameHint => 'مثال: تركيب ستائر';

  @override
  String get adCatNameHelper => 'يظهر للعملاء في البحث والحجز.';

  @override
  String get adCatIconLabel => 'الأيقونة';

  @override
  String get adCatIconLocked =>
      'أيقونات التصنيفات الأساسية ثابتة ولا يمكن تغييرها.';

  @override
  String get adCatErrName => 'يلزم إدخال اسم التصنيف.';

  @override
  String get adCatErrNameLong => 'اسم التصنيف طويل: 30 حرفًا كحد أقصى.';

  @override
  String get adCatErrTaken => 'يوجد تصنيف بهذا الاسم بالفعل.';

  @override
  String get adCatErrIcon => 'يلزم اختيار أيقونة.';

  @override
  String get adCatAddButton => 'إضافة';

  @override
  String get adCatSaveButton => 'حفظ التعديل';

  @override
  String get adCatSaving => 'جارٍ الحفظ';

  @override
  String get adCatCancel => 'إلغاء';

  @override
  String adCatDeactivateTitle(String name) {
    return 'تعطيل تصنيف «$name»؟';
  }

  @override
  String get adCatDeactivateBody =>
      'لن يظهر التصنيف للعملاء في البحث والحجز. الحجوزات الحالية لا تتأثر.';

  @override
  String get adCatDeactivateConfirm => 'تعطيل';

  @override
  String adCatDeactivatedSnack(String name) {
    return 'تم تعطيل تصنيف «$name».';
  }

  @override
  String adCatActivatedSnack(String name) {
    return 'تم تفعيل تصنيف «$name».';
  }

  @override
  String get adCatUndo => 'تراجع';

  @override
  String adCatAddedSnack(String name) {
    return 'تمت إضافة تصنيف «$name».';
  }

  @override
  String get adCatEditedSnack => 'تم حفظ التعديل.';

  @override
  String get errTooManyRequests =>
      'محاولات كثيرة في وقت قصير. يرجى الانتظار دقيقة ثم المحاولة مرة أخرى.';

  @override
  String get loginStaffLink => 'دخول فريق الإدارة';

  @override
  String get adLoginBackToLogin => 'الرجوع إلى تسجيل الدخول';

  @override
  String get termsReadLink => 'قراءة الشروط وسياسة الخصوصية';

  @override
  String get legalTitle => 'الشروط والخصوصية';

  @override
  String get legalTabTerms => 'الشروط';

  @override
  String get legalTabPrivacy => 'الخصوصية';

  @override
  String get accTermsRow => 'الشروط والخصوصية';

  @override
  String get accDeleteRow => 'حذف الحساب';

  @override
  String get accEditWorkProfile => 'تعديل ملف العمل';

  @override
  String get wpEditTitle => 'تعديل ملف العمل';

  @override
  String get wpEditSubtitle =>
      'تظهر التعديلات للعملاء فور الحفظ. الصورة والوثائق لا تتغير من هنا.';

  @override
  String get wpSaved => 'تم حفظ التعديلات';

  @override
  String get dlTitle => 'حذف الحساب';

  @override
  String get dlHeading => 'حذف الحساب نهائي';

  @override
  String get dlIntro =>
      'لا يمكن التراجع عن الحذف. ستُغلق جلساتك على كل الأجهزة ولن تتمكن من استعادة الحساب.';

  @override
  String get dlErasedTitle => 'ما الذي سيُمسح';

  @override
  String get dlErasedIdentity =>
      'الاسم والبريد الإلكتروني ورقم الهاتف والمنطقة';

  @override
  String get dlErasedWorkerFiles =>
      'صورتك ووثائقك وبيانات ملف العمل، ويختفي ملفك من البحث';

  @override
  String get dlErasedAddresses => 'عنوان حجوزاتك القديمة';

  @override
  String get dlErasedNotifications => 'الإشعارات ورموز التأكيد';

  @override
  String get dlErasedSessions => 'جلسات الدخول على كل الأجهزة';

  @override
  String get dlKeptTitle => 'ما الذي سيبقى';

  @override
  String get dlKeptHistory =>
      'سجل الحجوزات والتقييمات القديمة يظل ظاهرًا للطرف الآخر باسم «حساب محذوف» دون أي بيانات تعريفية';

  @override
  String get dlKeptEmailFree => 'يصبح بريدك الإلكتروني متاحًا للتسجيل من جديد';

  @override
  String get dlPasswordLabel => 'كلمة المرور';

  @override
  String get dlPasswordHelper => 'نطلبها للتأكد من أنك صاحب الحساب';

  @override
  String get dlErrPasswordRequired => 'كلمة المرور مطلوبة';

  @override
  String get dlErrPasswordWrong => 'كلمة المرور غير صحيحة';

  @override
  String get dlPrivacyLink => 'كيف نتعامل مع بياناتك: سياسة الخصوصية';

  @override
  String get dlButton => 'حذف حسابي نهائيًا';

  @override
  String get dlButtonBusy => 'جارٍ الحذف';

  @override
  String get dlConfirmTitle => 'حذف الحساب نهائيًا؟';

  @override
  String get dlConfirmBody => 'لن تتمكن من استعادة الحساب بعد الحذف.';

  @override
  String get dlConfirmAction => 'حذف الحساب';

  @override
  String get dlDoneSnack => 'تم حذف حسابك';

  @override
  String get dlActiveBookings =>
      'لا يمكن حذف الحساب لوجود حجز جارٍ (جديد أو مقبول أو قيد التنفيذ). يلزم إنهاؤه أو إلغاؤه أولًا.';

  @override
  String get dlViewBookings => 'عرض الحجوزات';

  @override
  String get adReportsRow => 'البلاغات';

  @override
  String get adReportsTitle => 'البلاغات';

  @override
  String get adReportsEmptyTitle => 'لا توجد بلاغات';

  @override
  String get adReportsEmptyBody =>
      'تظهر هنا البلاغات التي يرسلها العملاء والصنايعية من الحجوزات الجارية.';

  @override
  String get adReportFrom => 'مقدّم البلاغ';

  @override
  String get adReportAbout => 'المُبلَّغ عنه';

  @override
  String get adReportMessage => 'نص البلاغ';

  @override
  String get adReportBooking => 'الطلب';

  @override
  String get adReportSuspended => 'الحساب موقوف';

  @override
  String get adReportDeleted => 'الحساب محذوف';

  @override
  String get adSuspendAction => 'إيقاف الحساب';

  @override
  String get adSuspendTitle => 'إيقاف الحساب؟';

  @override
  String adSuspendBody(String name) {
    return 'لن يتمكن $name من تسجيل الدخول أو استخدام التطبيق، وسيختفي من نتائج البحث إن كان صنايعيًا. يمكنك إعادة التفعيل في أي وقت.';
  }

  @override
  String get adSuspendConfirm => 'إيقاف الحساب';

  @override
  String get adSuspendDone => 'تم إيقاف الحساب';

  @override
  String get adReactivateAction => 'إعادة تفعيل الحساب';

  @override
  String get adReactivateTitle => 'إعادة تفعيل الحساب؟';

  @override
  String adReactivateBody(String name) {
    return 'سيتمكن $name من تسجيل الدخول واستخدام التطبيق من جديد.';
  }

  @override
  String get adReactivateConfirm => 'إعادة التفعيل';

  @override
  String get adReactivateDone => 'تمت إعادة تفعيل الحساب';

  @override
  String get nbPhotosTitle => 'صور المشكلة (اختياري)';

  @override
  String get nbPhotosHelper =>
      'حتى 3 صور بصيغة JPG أو PNG، وحجم الصورة حتى 5 ميجابايت. تساعد الصنايعي على فهم المشكلة والتحضير لها.';

  @override
  String get nbPhotosAdd => 'إضافة صورة';

  @override
  String get nbPhotosRemove => 'حذف';

  @override
  String get nbPhotoErrType => 'الصورة غير صالحة. الصيغ المسموحة: JPG أو PNG.';

  @override
  String get nbSendingPhotos => 'جارٍ رفع الصور';

  @override
  String get nbSentPhotosFailed =>
      'تم إرسال طلبك، لكن تعذّر رفع بعض الصور. يمكنك وصف المشكلة للصنايعي عند التواصل معه بعد القبول.';

  @override
  String get bkBoxPhotos => 'صور المشكلة';

  @override
  String get bkPhotoLoadFailed => 'تعذّر تحميل الصورة. اضغط لإعادة المحاولة.';

  @override
  String get dlErasedPhotos => 'صور المشكلة التي أرفقتها بطلباتك';
}
