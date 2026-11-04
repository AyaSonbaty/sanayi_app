import '../../l10n/app_localizations.dart';

/// تواريخ وأحجام بأرقام غربية دايمًا (قاعدة المشروع)، من غير الاعتماد على intl.

const _monthsAr = [
  'يناير',
  'فبراير',
  'مارس',
  'أبريل',
  'مايو',
  'يونيو',
  'يوليو',
  'أغسطس',
  'سبتمبر',
  'أكتوبر',
  'نوفمبر',
  'ديسمبر',
];

const _monthsEn = [
  'January',
  'February',
  'March',
  'April',
  'May',
  'June',
  'July',
  'August',
  'September',
  'October',
  'November',
  'December',
];

/// "17 أكتوبر 2026" أو "17 October 2026".
String formatDate(DateTime? date, {required bool arabic}) {
  if (date == null) return '-';
  final local = date.toLocal();
  final months = arabic ? _monthsAr : _monthsEn;
  return '${local.day} ${months[local.month - 1]} ${local.year}';
}

/// الفرق بالأيام بين تاريخين بحسب اليوم على الجهاز (مش بعدد الساعات).
int daysAgo(DateTime date, {DateTime? now}) {
  final a = date.toLocal();
  final b = (now ?? DateTime.now()).toLocal();
  final dayA = DateTime(a.year, a.month, a.day);
  final dayB = DateTime(b.year, b.month, b.day);
  return dayB.difference(dayA).inDays;
}

/// "اليوم" / "أمس" / "قبل يومين" / "قبل 5 أيام" / "قبل 12 يومًا".
String relativeDay(AppLocalizations l10n, DateTime? date) {
  if (date == null) return '-';
  final days = daysAgo(date);
  if (days <= 0) return l10n.relToday;
  if (days == 1) return l10n.relYesterday;
  if (days == 2) return l10n.relTwoDays;
  if (days <= 10) return l10n.relFewDays(days);
  return l10n.relManyDays(days);
}

/// حجم الملف بالميجابايت: "1.2" (أقل قيمة 0.1).
String megabytes(int bytes) {
  final mb = bytes / (1024 * 1024);
  final value = mb < 0.1 ? 0.1 : mb;
  return value.toStringAsFixed(1);
}

/// 11 رقم محلي (01001234567) من الرقم المخزّن (+201001234567).
String localPhone(String? stored) {
  final value = (stored ?? '').trim();
  if (value.startsWith('+20')) return '0${value.substring(3)}';
  if (value.startsWith('20') && value.length == 12) return '0${value.substring(2)}';
  return value;
}

/// الحرف الأول من الاسم لدايرة الصورة.
String initialOf(String name) {
  final trimmed = name.trim();
  if (trimmed.isEmpty) return '?';
  return String.fromCharCode(trimmed.runes.first);
}
