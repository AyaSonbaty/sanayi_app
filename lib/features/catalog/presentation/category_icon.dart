import 'package:flutter/material.dart';

/// أيقونة التصنيف من اسم الأيقونة اللي جاي من الـ API (أسماء Material Symbols).
/// أول 8 أيقونات هي التصنيفات الأساسية (ثابتة)، وآخر 8 هي اللي يختار منها الأدمن لتصنيف جديد.
IconData categoryIcon(String iconName) => switch (iconName) {
      'plumbing' => Icons.plumbing_rounded,
      'bolt' => Icons.bolt_rounded,
      'carpenter' => Icons.carpenter_rounded,
      'format_paint' => Icons.format_paint_rounded,
      'ac_unit' => Icons.ac_unit_rounded,
      'home_repair_service' => Icons.home_repair_service_rounded,
      'cleaning_services' => Icons.cleaning_services_rounded,
      'more_horiz' => Icons.more_horiz_rounded,
      'build' => Icons.build_rounded,
      'handyman' => Icons.handyman_rounded,
      'construction' => Icons.construction_rounded,
      'pest_control' => Icons.pest_control_rounded,
      'roofing' => Icons.roofing_rounded,
      'window' => Icons.window_rounded,
      'local_shipping' => Icons.local_shipping_rounded,
      'yard' => Icons.yard_rounded,
      _ => Icons.handyman_rounded,
    };

/// الأيقونات المتاحة للتصنيف الجديد (نفس قايمة السيرفر بالظبط: CategoryRules.PickerIcons).
const kCategoryPickerIcons = <String>[
  'build',
  'handyman',
  'construction',
  'pest_control',
  'roofing',
  'window',
  'local_shipping',
  'yard',
];
