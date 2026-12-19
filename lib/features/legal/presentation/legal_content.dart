/// نصوص الشروط وسياسة الخصوصية. مكتوبة بالعربي والإنجليزي هنا (مش في ملفات ARB) علشان طولها،
/// والشاشة بتاخد النسخة حسب لغة التطبيق. أي تغيير في سلوك التطبيق (زي حذف الحساب) لازم
/// ينعكس هنا، لأن الكلام ده وعد للمستخدم.
class LegalSection {
  const LegalSection({required this.title, required this.paragraphs});

  final String title;
  final List<String> paragraphs;
}

const legalUpdatedAr = 'آخر تحديث: 5 ديسمبر 2026';
const legalUpdatedEn = 'Last updated: 5 December 2026';

List<LegalSection> termsSections({required bool arabic}) =>
    arabic ? _termsAr : _termsEn;

List<LegalSection> privacySections({required bool arabic}) =>
    arabic ? _privacyAr : _privacyEn;

// ------------------------------------------------------------------ العربية

const _termsAr = [
  LegalSection(
    title: '1. عن الخدمة',
    paragraphs: [
      'صنايعي منصة تربط العملاء بالصنايعية في دمياط لطلب خدمات الصيانة والإصلاح، '
          'وتساعد على تنظيم الطلبات ومتابعة حالتها.',
      'صنايعي وسيط فقط: لا ينفّذ الأعمال بنفسه، وليس طرفًا في الاتفاق على العمل بين العميل والصنايعي.',
    ],
  ),
  LegalSection(
    title: '2. الحساب',
    paragraphs: [
      'يلزم إدخال بيانات صحيحة (الاسم والبريد الإلكتروني ورقم الهاتف). يُسمح بحساب واحد لكل بريد إلكتروني.',
      'كلمة المرور مسؤوليتك، ولا تشاركها مع أحد. يمكن للإدارة إيقاف أي حساب يخالف هذه الشروط.',
    ],
  ),
  LegalSection(
    title: '3. الحجوزات والأسعار',
    paragraphs: [
      'لا يُعد الطلب مؤكدًا إلا بعد قبول الصنايعي له، ويظهر رقم هاتف كل طرف للطرف الآخر بعد القبول فقط.',
      'السعر المعروض في الملف هو سعر «يبدأ من» وقد يختلف بعد المعاينة. يُتفق على السعر النهائي بين العميل والصنايعي.',
    ],
  ),
  LegalSection(
    title: '4. الصنايعية والتوثيق',
    paragraphs: [
      'يرفع الصنايعي صورة الهوية ووثيقة تثبت الخبرة، ويراجعها فريق الإدارة قبل ظهور الملف للعملاء.',
      'التوثيق يعني مراجعة الوثائق المقدمة فقط، ولا يُعد ضمانًا لجودة العمل أو التزامًا بموعد.',
    ],
  ),
  LegalSection(
    title: '5. التقييمات والبلاغات',
    paragraphs: [
      'يجب أن يعبّر التقييم عن تجربة حقيقية. يُمنع المحتوى المسيء أو المضلل.',
      'يمكن الإبلاغ عن مشكلة في حجز، وتراجعها الإدارة.',
    ],
  ),
  LegalSection(
    title: '6. الاستخدام المحظور',
    paragraphs: [
      'يُمنع انتحال شخصية، أو إدخال بيانات مزيفة، أو مضايقة المستخدمين، أو استخدام التطبيق لغير غرضه.',
    ],
  ),
  LegalSection(
    title: '7. حذف الحساب',
    paragraphs: [
      'يمكنك حذف حسابك في أي وقت من «حسابي» بعد انتهاء الحجوزات الجارية. '
          'تفاصيل ما يُمسح وما يبقى في سياسة الخصوصية.',
    ],
  ),
  LegalSection(
    title: '8. حدود المسؤولية',
    paragraphs: [
      'بالقدر الذي يسمح به القانون، لا يضمن صنايعي جودة الأعمال أو مواعيدها، ولا يتحمل مسؤولية '
          'الخلافات أو الأضرار الناتجة عن الاتفاق بين العميل والصنايعي.',
    ],
  ),
  LegalSection(
    title: '9. التعديل على الشروط',
    paragraphs: [
      'قد نحدّث هذه الشروط من وقت لآخر. استمرارك في استخدام التطبيق بعد التحديث يعني موافقتك عليها.',
    ],
  ),
];

const _privacyAr = [
  LegalSection(
    title: '1. البيانات التي نجمعها',
    paragraphs: [
      'الحساب: الاسم والبريد الإلكتروني ورقم الهاتف والمنطقة وكلمة المرور.',
      'الصنايعي: الاسم الظاهر والنبذة وسنوات الخبرة والسعر والصورة الشخصية وصورة الهوية ووثيقة الخبرة.',
      'الحجوزات: العنوان ووصف المشكلة وصور المشكلة الاختيارية (حتى 3 صور) والمواعيد والتقييمات والبلاغات.',
    ],
  ),
  LegalSection(
    title: '2. كيف نستخدمها',
    paragraphs: [
      'لتشغيل الحجوزات، ومراجعة ملفات الصنايعية، وإرسال رموز التأكيد على البريد الإلكتروني، '
          'وعرض الإشعارات داخل التطبيق.',
    ],
  ),
  LegalSection(
    title: '3. من يرى بياناتك',
    paragraphs: [
      'يرى العميل والصنايعي المرتبطان بالحجز اسم الطرف الآخر وتفاصيل الحجز، ولا يظهر رقم الهاتف إلا بعد قبول الحجز.',
      'صورة الهوية ووثيقة الخبرة خاصة: لا تُعرض للعملاء، ويراجعها فريق الإدارة فقط.',
      'صور المشكلة التي يرفقها العميل بطلبه يراها الصنايعي المرتبط بالحجز فقط، ولا تُعرض لغيره.',
      'لا نبيع بياناتك ولا نستخدمها في الإعلانات.',
    ],
  ),
  LegalSection(
    title: '4. حماية البيانات',
    paragraphs: [
      'لا نحفظ كلمة المرور كما هي، بل بصيغة مشفّرة أحادية الاتجاه. جلسة الدخول على هاتفك محفوظة في '
          'التخزين الآمن للجهاز، وملفات الوثائق محفوظة في مخزن خاص غير متاح للعامة.',
      'لا يوجد نظام آمن بنسبة 100%، لكننا نحرص على تقليل المخاطر.',
    ],
  ),
  LegalSection(
    title: '5. الاحتفاظ بالبيانات وحذف الحساب',
    paragraphs: [
      'عند حذف حسابك: يُمسح الاسم والبريد الإلكتروني والهاتف والمنطقة، وتُحذف الصورة والوثائق '
          'وصور المشكلة التي أرفقتها بطلباتك والإشعارات ورموز التأكيد، ويُمسح عنوان حجوزاتك القديمة، وتُغلق جلساتك على كل الأجهزة.',
      'يبقى سجل الحجوزات والتقييمات القديمة ظاهرًا للطرف الآخر باسم «حساب محذوف» ومن غير أي بيانات تعريفية.',
      'يصبح البريد الإلكتروني متاحًا للتسجيل من جديد. الحذف نهائي ولا يمكن التراجع عنه.',
    ],
  ),
  LegalSection(
    title: '6. حقوقك',
    paragraphs: [
      'يمكنك تعديل بياناتك في أي وقت من «حسابي»، أو حذف حسابك بالكامل كما هو موضح أعلاه.',
    ],
  ),
];

// ------------------------------------------------------------------ English

const _termsEn = [
  LegalSection(
    title: '1. About the service',
    paragraphs: [
      'Sanayi is a platform that connects customers with craftsmen in Damietta for repair and maintenance '
          'work, and helps organise requests and follow their status.',
      'Sanayi is only an intermediary: it does not carry out the work itself and is not a party to the '
          'agreement between the customer and the craftsman.',
    ],
  ),
  LegalSection(
    title: '2. Your account',
    paragraphs: [
      'Please give correct details (name, email and phone number). One account is allowed per email address.',
      'Your password is your responsibility, so do not share it. The admin team may suspend any account '
          'that breaks these terms.',
    ],
  ),
  LegalSection(
    title: '3. Bookings and prices',
    paragraphs: [
      'A request is only confirmed once the craftsman accepts it. Each side sees the other side\'s phone '
          'number only after acceptance.',
      'The price on a profile is a "starting from" price and may change after inspection. The final price '
          'is agreed between the customer and the craftsman.',
    ],
  ),
  LegalSection(
    title: '4. Craftsmen and verification',
    paragraphs: [
      'A craftsman uploads an ID photo and a document proving experience. The admin team reviews them '
          'before the profile is shown to customers.',
      'Verification only means the submitted documents were reviewed. It is not a guarantee of the quality '
          'of the work or of any appointment.',
    ],
  ),
  LegalSection(
    title: '5. Reviews and reports',
    paragraphs: [
      'A review must reflect a real experience. Abusive or misleading content is not allowed.',
      'You can report a problem with a booking, and the admin team will look into it.',
    ],
  ),
  LegalSection(
    title: '6. Prohibited use',
    paragraphs: [
      'Do not impersonate anyone, enter fake details, harass other users, or use the app for any purpose '
          'other than its own.',
    ],
  ),
  LegalSection(
    title: '7. Deleting your account',
    paragraphs: [
      'You can delete your account at any time from Account, once your ongoing bookings are finished. '
          'The Privacy Policy explains what is erased and what remains.',
    ],
  ),
  LegalSection(
    title: '8. Limit of liability',
    paragraphs: [
      'As far as the law allows, Sanayi does not guarantee the quality or timing of any work, and is not '
          'responsible for disputes or damage arising from the agreement between customer and craftsman.',
    ],
  ),
  LegalSection(
    title: '9. Changes to these terms',
    paragraphs: [
      'We may update these terms from time to time. Continuing to use the app after an update means you '
          'accept it.',
    ],
  ),
];

const _privacyEn = [
  LegalSection(
    title: '1. What we collect',
    paragraphs: [
      'Account: name, email address, phone number, area and password.',
      'Craftsmen: display name, bio, years of experience, price, profile photo, ID photo and experience document.',
      'Bookings: address, problem description, optional photos of the problem (up to 3), dates, reviews and reports.',
    ],
  ),
  LegalSection(
    title: '2. How we use it',
    paragraphs: [
      'To run bookings, review craftsman profiles, send confirmation codes by email, and show in-app '
          'notifications.',
    ],
  ),
  LegalSection(
    title: '3. Who can see your data',
    paragraphs: [
      'The customer and the craftsman on a booking see each other\'s name and the booking details. A phone '
          'number is shown only after the booking is accepted.',
      'The ID photo and experience document are private: they are never shown to customers and only the '
          'admin team reviews them.',
      'Photos of the problem that a customer attaches to a request are visible only to the craftsman on that '
          'booking, and to no one else.',
      'We do not sell your data and we do not use it for advertising.',
    ],
  ),
  LegalSection(
    title: '4. How we protect it',
    paragraphs: [
      'We never store your password as it is, only as a one-way hash. Your sign-in session on your phone is '
          'kept in the device\'s secure storage, and document files are kept in private storage that is not '
          'publicly reachable.',
      'No system is 100% secure, but we work to keep the risk low.',
    ],
  ),
  LegalSection(
    title: '5. Retention and account deletion',
    paragraphs: [
      'When you delete your account: your name, email, phone and area are erased; your photo, documents, '
          'the photos of the problem you attached to your requests, notifications and confirmation codes are deleted; the address on your old bookings is erased; and '
          'all your sessions on every device are closed.',
      'The record of old bookings and reviews stays visible to the other side under the name "Deleted '
          'account", with no identifying details.',
      'Your email address becomes available for a new registration. Deletion is permanent and cannot be undone.',
    ],
  ),
  LegalSection(
    title: '6. Your rights',
    paragraphs: [
      'You can edit your details at any time from Account, or delete your account completely as described above.',
    ],
  ),
];
