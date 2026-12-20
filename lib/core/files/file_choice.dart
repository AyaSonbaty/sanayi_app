import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';

/// ملف اتختار من الموبايل وجاهز للرفع.
class PickedFile {
  const PickedFile({required this.name, required this.bytes});

  final String name;
  final Uint8List bytes;

  int get size => bytes.length;
}

/// الحدود اللي بنفحصها في التطبيق قبل الرفع. السيرفر بيفحص تاني (الأصل عنده).
const maxUploadBytes = 5 * 1024 * 1024;
const _imageExtensions = ['jpg', 'jpeg', 'png'];
const _documentExtensions = ['jpg', 'jpeg', 'png', 'pdf'];

String fileExtension(String name) {
  final dot = name.lastIndexOf('.');
  return dot < 0 ? '' : name.substring(dot + 1).toLowerCase();
}

bool isAllowedExtension(String name, {bool imagesOnly = false}) =>
    (imagesOnly ? _imageExtensions : _documentExtensions)
        .contains(fileExtension(name));

/// الملف الوحيد اللي بيتعامل مع حزمة file_picker، علشان لو الحزمة غيّرت شكل الـ API
/// (وده حصل في الإصدارات 11 و12 و13) التعديل يكون هنا بس.
///
/// مكتوب لإصدار 13: `FilePicker.pickFile(...)` ميثود static بترجّع `PlatformFile?`،
/// والملف بيتقرا بـ `readAsBytes()`. يرجّع null لو المستخدم قفل الاختيار من غير ما يختار.
Future<PickedFile?> pickFileFromDevice({bool imagesOnly = false}) async {
  final PlatformFile? file = await FilePicker.pickFile(
    type: FileType.custom,
    allowedExtensions: imagesOnly ? _imageExtensions : _documentExtensions,
  );
  if (file == null) return null;

  final Uint8List bytes = await file.readAsBytes();
  return PickedFile(name: file.name, bytes: bytes);
}

/// نفس [pickFileFromDevice] بس بتسجّل أي استثناء في الـ Console وترجّع null،
/// فالضغط على زرار الاختيار ما يكسرش الشاشة. لو الاختيار مش بيفتح، ابعتيلي سطر "pickFile failed".
Future<PickedFile?> pickFileSafely({bool imagesOnly = false}) async {
  try {
    return await pickFileFromDevice(imagesOnly: imagesOnly);
  } catch (e) {
    debugPrint('pickFile failed: $e');
    return null;
  }
}

