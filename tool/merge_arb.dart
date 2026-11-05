// ignore_for_file: avoid_print
// يدمج نصوص المرحلة 3 في ملفات الترجمة، ويتأكد إن كل مفتاح مستخدم في الكود موجود.
//
//   dart run tool/merge_arb.dart            دمج ثم فحص
//   dart run tool/merge_arb.dart --check    فحص بس (من غير ما يكتب أي حاجة)
//
// لازم يتشغّل من جذر مشروع Flutter (جنب pubspec.yaml).
// لو أي مفتاح من نصوص المرحلة 3 موجود قبل كده في app_ar.arb أو app_en.arb، بيوقف من غير ما يكتب أي حاجة
// ويطبع المفاتيح المتعارضة.

import 'dart:convert';
import 'dart:io';

const _langs = ['ar', 'en'];
const _encoder = JsonEncoder.withIndent('  ');

Map<String, dynamic> _readJson(File file) =>
    jsonDecode(file.readAsStringSync()) as Map<String, dynamic>;

void main(List<String> args) {
  final checkOnly = args.contains('--check');

  if (!checkOnly) {
    final code = _merge();
    if (code != 0) exit(code);
  }
  exit(_check());
}

int _merge() {
  final merged = <String, Map<String, dynamic>>{};
  var alreadyMerged = 0;

  for (final lang in _langs) {
    final target = File('lib/l10n/app_$lang.arb');
    final part = File('l10n_additions/app_${lang}_phase3.json');

    if (!target.existsSync()) {
      stderr.writeln('الملف ${target.path} مش موجود. شغّلي الأمر من جذر المشروع.');
      return 1;
    }
    if (!part.existsSync()) {
      stderr.writeln('الملف ${part.path} مش موجود.');
      return 1;
    }

    final base = _readJson(target);
    final extra = _readJson(part);
    final clashes = extra.keys.where(base.containsKey).toList();
    final identical =
        clashes.every((k) => jsonEncode(base[k]) == jsonEncode(extra[k]));

    // اتدمج قبل كده بالظبط: مفيش حاجة نعملها.
    if (clashes.isNotEmpty && clashes.length == extra.length && identical) {
      alreadyMerged++;
      continue;
    }

    if (clashes.isNotEmpty) {
      stderr.writeln('[$lang] مفاتيح موجودة قبل كده (ما اتكتبش أي حاجة):');
      for (final key in clashes.where((k) => !k.startsWith('@'))) {
        stderr.writeln('  $key');
      }
      return 1;
    }

    merged[lang] = {...base, ...extra};
  }

  if (alreadyMerged == _langs.length) {
    print('نصوص المرحلة 3 متدمجة قبل كده.');
    return 0;
  }
  if (alreadyMerged != 0) {
    stderr.writeln('لغة واحدة بس متدمجة والتانية لأ. راجعي الملفين يدويًا.');
    return 1;
  }

  final backup = Directory('l10n_additions/backup_before_phase3')
    ..createSync(recursive: true);
  for (final entry in merged.entries) {
    final target = File('lib/l10n/app_${entry.key}.arb');
    target.copySync('${backup.path}/app_${entry.key}.arb');
    target.writeAsStringSync('${_encoder.convert(entry.value)}\n');
  }

  print('تم الدمج. نسخة من الملفات القديمة في ${backup.path}');
  return 0;
}

/// بيقارن مفاتيح اللغتين، ويدوّر في كود lib على كل `l10n.<مفتاح>` ويتأكد إنه معرّف.
int _check() {
  final keys = <String, Set<String>>{};
  for (final lang in _langs) {
    final file = File('lib/l10n/app_$lang.arb');
    if (!file.existsSync()) {
      stderr.writeln('الملف ${file.path} مش موجود. شغّلي الأمر من جذر المشروع.');
      return 1;
    }
    keys[lang] =
        _readJson(file).keys.where((k) => !k.startsWith('@')).toSet();
  }

  var problems = 0;

  final onlyAr = keys['ar']!.difference(keys['en']!);
  final onlyEn = keys['en']!.difference(keys['ar']!);
  if (onlyAr.isNotEmpty) {
    problems++;
    stderr.writeln('مفاتيح في العربي بس: ${(onlyAr.toList()..sort()).join(', ')}');
  }
  if (onlyEn.isNotEmpty) {
    problems++;
    stderr.writeln('مفاتيح في الإنجليزي بس: ${(onlyEn.toList()..sort()).join(', ')}');
  }

  const builtIn = {'localeName', 'runtimeType', 'hashCode'};
  final pattern = RegExp(r'\bl10n\.(\w+)');
  final missing = <String, Set<String>>{};

  for (final entity in Directory('lib').listSync(recursive: true)) {
    if (entity is! File) continue;
    final path = entity.path.replaceAll('\\', '/');
    if (!path.endsWith('.dart') || path.contains('app_localizations')) continue;

    for (final match in pattern.allMatches(entity.readAsStringSync())) {
      final key = match.group(1)!;
      if (builtIn.contains(key)) continue;
      if (!keys['ar']!.contains(key) || !keys['en']!.contains(key)) {
        missing.putIfAbsent(key, () => <String>{}).add(path);
      }
    }
  }

  if (missing.isNotEmpty) {
    problems++;
    stderr.writeln('مفاتيح مستخدمة في الكود وناقصة من ملفات الترجمة:');
    for (final key in (missing.keys.toList()..sort())) {
      stderr.writeln('  $key  (${(missing[key]!.toList()..sort()).first})');
    }
  }

  if (problems == 0) {
    print('فحص الترجمة سليم: ${keys['ar']!.length} مفتاح في كل لغة، وكل المفاتيح المستخدمة معرّفة.');
    return 0;
  }
  return 2;
}
