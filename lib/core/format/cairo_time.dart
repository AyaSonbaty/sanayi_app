import '../../l10n/app_localizations.dart';

/// توقيت القاهرة بنفس قاعدة السيرفر (CairoTime.cs): UTC+2 شتاءً، و UTC+3 من آخر جمعة في أبريل
/// لحد نهاية آخر خميس في أكتوبر (من 2023). القاعدة مكتوبة بإيدينا مش من TimeZone الجهاز، علشان
/// الموعد يظهر صح حتى لو الـ emulator على توقيت تاني. والأرقام غربية دايمًا.
///
/// «وقت القاهرة» هنا = [DateTime] علامته UTC بس أجزاؤه (الساعة واليوم...) هي الساعة على حيطة القاهرة.
/// ما تناديش عليه `toLocal()` ولا تقارنه بوقت عادي: حوّله بـ [cairoToInstant] الأول.

const _daysAr = [
  'الأحد',
  'الإثنين',
  'الثلاثاء',
  'الأربعاء',
  'الخميس',
  'الجمعة',
  'السبت',
];

const _daysEn = [
  'Sunday',
  'Monday',
  'Tuesday',
  'Wednesday',
  'Thursday',
  'Friday',
  'Saturday',
];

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

/// التواريخ اللي جاية من السيرفر UTC. لو الـ "Z" ناقصة بنضيفها، وبنسيب الوقت UTC (من غير toLocal).
DateTime? parseUtc(Object? value) {
  if (value is! String || value.isEmpty) return null;
  final hasZone =
      value.endsWith('Z') || RegExp(r'[+-]\d\d:\d\d$').hasMatch(value);
  return DateTime.parse(hasZone ? value : '${value}Z').toUtc();
}

DateTime _lastWeekday(int year, int month, int weekday) {
  var day = DateTime.utc(year, month + 1, 0);
  while (day.weekday != weekday) {
    day = day.subtract(const Duration(days: 1));
  }
  return day;
}

bool _isSummerTime(DateTime utc) {
  if (utc.year < 2023) return false;
  final start = _lastWeekday(utc.year, DateTime.april, DateTime.friday)
      .subtract(const Duration(hours: 2));
  final end = _lastWeekday(utc.year, DateTime.october, DateTime.thursday)
      .add(const Duration(days: 1))
      .subtract(const Duration(hours: 3));
  return !utc.isBefore(start) && utc.isBefore(end);
}

/// لحظة (UTC) → ساعة القاهرة.
DateTime toCairo(DateTime instant) {
  final utc = instant.toUtc();
  return utc.add(Duration(hours: _isSummerTime(utc) ? 3 : 2));
}

/// «دلوقتي» بتوقيت القاهرة.
DateTime cairoNow() => toCairo(DateTime.now());

/// ساعة القاهرة → اللحظة الحقيقية (UTC). بنستخدمها لما العميل يختار تاريخ ووقت للطلب.
DateTime cairoToInstant(DateTime wall) {
  final asUtc = DateTime.utc(wall.year, wall.month, wall.day, wall.hour, wall.minute);
  final offset = _isSummerTime(asUtc.subtract(const Duration(hours: 2))) ? 3 : 2;
  return asUtc.subtract(Duration(hours: offset));
}

/// بداية اليوم (00:00) في ساعة القاهرة.
DateTime cairoDayStart(DateTime wall) =>
    DateTime.utc(wall.year, wall.month, wall.day);

bool isSameWallDay(DateTime a, DateTime b) =>
    a.year == b.year && a.month == b.month && a.day == b.day;

/// "10:00 ص" أو "10:00 AM".
String formatClock(DateTime wall, {required bool arabic}) {
  var hour = wall.hour % 12;
  if (hour == 0) hour = 12;
  final minute = wall.minute.toString().padLeft(2, '0');
  final suffix = wall.hour < 12 ? (arabic ? 'ص' : 'AM') : (arabic ? 'م' : 'PM');
  return '$hour:$minute $suffix';
}

/// "السبت 24 أكتوبر" أو "Saturday, 24 October".
String formatWallDay(DateTime wall, {required bool arabic}) {
  final days = arabic ? _daysAr : _daysEn;
  final months = arabic ? _monthsAr : _monthsEn;
  final name = days[wall.weekday % 7];
  final month = months[wall.month - 1];
  return arabic ? '$name ${wall.day} $month' : '$name, ${wall.day} $month';
}

/// "24 أكتوبر" أو "24 October".
String formatDayMonth(DateTime wall, {required bool arabic}) {
  final months = arabic ? _monthsAr : _monthsEn;
  return '${wall.day} ${months[wall.month - 1]}';
}

/// "السبت 24 أكتوبر · 10:00 ص" بتوقيت القاهرة (موعد الحجز).
String formatBookingMoment(DateTime? instant, {required bool arabic}) {
  if (instant == null) return '-';
  final wall = toCairo(instant);
  return '${formatWallDay(wall, arabic: arabic)} · ${formatClock(wall, arabic: arabic)}';
}

/// "24 أكتوبر 2026" بتوقيت القاهرة.
String formatCairoDate(DateTime? instant, {required bool arabic}) {
  if (instant == null) return '-';
  final wall = toCairo(instant);
  return '${formatDayMonth(wall, arabic: arabic)} ${wall.year}';
}

/// الجمع العربي: 1 مفرد، 2 مثنى، 3 لـ 10 جمع قلة، 11 فأكثر تمييز مفرد.
enum PluralForm { one, two, few, many }

PluralForm pluralForm(int n) {
  if (n <= 1) return PluralForm.one;
  if (n == 2) return PluralForm.two;
  if (n <= 10) return PluralForm.few;
  return PluralForm.many;
}

enum DayGroup { today, yesterday, older }

DayGroup dayGroupOf(DateTime instant, {DateTime? now}) {
  final wall = toCairo(instant);
  final today = cairoDayStart(toCairo(now ?? DateTime.now()));
  final day = cairoDayStart(wall);
  final diff = today.difference(day).inDays;
  if (diff <= 0) return DayGroup.today;
  if (diff == 1) return DayGroup.yesterday;
  return DayGroup.older;
}

/// وقت الإشعار: "الآن" / "منذ 10 دقائق" / "منذ ساعة" / "أمس · 6:20 م" / "14 أكتوبر".
String notificationTime(
  AppLocalizations l10n,
  DateTime instant, {
  required bool arabic,
  DateTime? now,
}) {
  final current = now ?? DateTime.now();
  final minutes = current.difference(instant).inMinutes;

  switch (dayGroupOf(instant, now: current)) {
    case DayGroup.today:
      if (minutes < 1) return l10n.ntfNow;
      if (minutes < 60) {
        return switch (pluralForm(minutes)) {
          PluralForm.one => l10n.ntfMinOne,
          PluralForm.two => l10n.ntfMinTwo,
          PluralForm.few => l10n.ntfMinFew(minutes),
          PluralForm.many => l10n.ntfMinMany(minutes),
        };
      }
      final hours = minutes ~/ 60;
      return switch (pluralForm(hours)) {
        PluralForm.one => l10n.ntfHourOne,
        PluralForm.two => l10n.ntfHourTwo,
        PluralForm.few => l10n.ntfHourFew(hours),
        PluralForm.many => l10n.ntfHourMany(hours),
      };
    case DayGroup.yesterday:
      return l10n.ntfYesterdayAt(formatClock(toCairo(instant), arabic: arabic));
    case DayGroup.older:
      return formatDayMonth(toCairo(instant), arabic: arabic);
  }
}
