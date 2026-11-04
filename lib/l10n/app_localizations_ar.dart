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
  String get onbStep2Title => 'التخصصات';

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
      'يمكن اختيار أكثر من تخصص. تظهر في ملفك وفي نتائج البحث.';

  @override
  String onbCategoriesCounter(int n, int total) {
    return 'تم اختيار $n من $total';
  }

  @override
  String get onbCategoriesError => 'يلزم اختيار تخصص واحد على الأقل للمتابعة.';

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
}
