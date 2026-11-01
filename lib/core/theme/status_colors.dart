import 'package:flutter/material.dart';

/// لون نص وخلفية لحالة واحدة.
@immutable
class StatusColor {
  const StatusColor({required this.foreground, required this.background});

  final Color foreground;
  final Color background;
}

/// ألوان الحالات الست للحجز (صفحة 2 في الـ PDF). الحالة دايمًا لون + أيقونة + اسم معًا.
@immutable
class StatusColors extends ThemeExtension<StatusColors> {
  const StatusColors({
    required this.pending,
    required this.accepted,
    required this.inProgress,
    required this.completed,
    required this.rejected,
    required this.cancelled,
  });

  static const light = StatusColors(
    pending: StatusColor(
      foreground: Color(0xFF7A5200),
      background: Color(0xFFFFEFC7),
    ),
    accepted: StatusColor(
      foreground: Color(0xFF0B645C),
      background: Color(0xFFD6EFEA),
    ),
    inProgress: StatusColor(
      foreground: Color(0xFF24508F),
      background: Color(0xFFDEE8F8),
    ),
    completed: StatusColor(
      foreground: Color(0xFF2D6A2D),
      background: Color(0xFFDDEFD4),
    ),
    rejected: StatusColor(
      foreground: Color(0xFFAD2420),
      background: Color(0xFFFADCD9),
    ),
    cancelled: StatusColor(
      foreground: Color(0xFF55554A),
      background: Color(0xFFE8E4D6),
    ),
  );

  final StatusColor pending;
  final StatusColor accepted;
  final StatusColor inProgress;
  final StatusColor completed;
  final StatusColor rejected;
  final StatusColor cancelled;

  @override
  StatusColors copyWith({
    StatusColor? pending,
    StatusColor? accepted,
    StatusColor? inProgress,
    StatusColor? completed,
    StatusColor? rejected,
    StatusColor? cancelled,
  }) =>
      StatusColors(
        pending: pending ?? this.pending,
        accepted: accepted ?? this.accepted,
        inProgress: inProgress ?? this.inProgress,
        completed: completed ?? this.completed,
        rejected: rejected ?? this.rejected,
        cancelled: cancelled ?? this.cancelled,
      );

  // ثيم واحد فاتح بس، فمفيش تدرّج بين قيمتين.
  @override
  StatusColors lerp(ThemeExtension<StatusColors>? other, double t) => this;
}

extension StatusColorsX on ThemeData {
  StatusColors get statusColors => extension<StatusColors>() ?? StatusColors.light;
}