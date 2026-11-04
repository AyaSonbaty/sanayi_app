import 'package:flutter/material.dart';

/// أيقونة التصنيف من اسم الأيقونة اللي جاي من الـ API (أسماء Material Symbols).
IconData categoryIcon(String iconName) => switch (iconName) {
      'plumbing' => Icons.plumbing_rounded,
      'bolt' => Icons.bolt_rounded,
      'carpenter' => Icons.carpenter_rounded,
      'format_paint' => Icons.format_paint_rounded,
      'ac_unit' => Icons.ac_unit_rounded,
      'home_repair_service' => Icons.home_repair_service_rounded,
      'cleaning_services' => Icons.cleaning_services_rounded,
      'more_horiz' => Icons.more_horiz_rounded,
      _ => Icons.handyman_rounded,
    };
