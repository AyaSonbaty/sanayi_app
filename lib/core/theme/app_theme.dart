import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'status_colors.dart';

import 'app_tokens.dart';

class AppTheme {
  AppTheme._();

  static const Color background = Color(0xFFFAF4E4);

  static const ColorScheme _scheme = ColorScheme(
    brightness: Brightness.light,
    primary: Color(0xFF4A5C21),
    onPrimary: Color(0xFFFFFFFF),
    primaryContainer: Color(0xFFDFE9C6),
    onPrimaryContainer: Color(0xFF1C2808),
    secondary: Color(0xFFA94E0C),
    onSecondary: Color(0xFFFFFFFF),
    secondaryContainer: Color(0xFFFFDDC6),
    onSecondaryContainer: Color(0xFF391600),
    error: Color(0xFFB3261E),
    onError: Color(0xFFFFFFFF),
    errorContainer: Color(0xFFF9DEDC),
    onErrorContainer: Color(0xFF410E0B),
    surface: Color(0xFFFFFCF5),
    onSurface: Color(0xFF2B2A1E),
    surfaceContainer: Color(0xFFF3ECD9),
    surfaceContainerHigh: Color(0xFFECE4CD),
    onSurfaceVariant: Color(0xFF5B5A47),
    outline: Color(0xFF85846B),
    outlineVariant: Color(0xFFDAD2B8),
    inverseSurface: Color(0xFF32311F),
    onInverseSurface: Color(0xFFF7F1DF),
    inversePrimary: Color(0xFFBBCF8A),
  );

  static TextStyle _s(double size, double lineHeight, FontWeight weight) =>
      GoogleFonts.cairo(
        fontSize: size,
        height: lineHeight / size,
        fontWeight: weight,
      );

  static TextTheme _textTheme() => TextTheme(
        displayLarge: _s(57, 72, FontWeight.w700),
        displayMedium: _s(45, 60, FontWeight.w700),
        displaySmall: _s(36, 48, FontWeight.w700),
        headlineLarge: _s(32, 44, FontWeight.w700),
        headlineMedium: _s(28, 40, FontWeight.w700),
        headlineSmall: _s(24, 36, FontWeight.w600),
        titleLarge: _s(22, 32, FontWeight.w600),
        titleMedium: _s(16, 26, FontWeight.w600),
        titleSmall: _s(14, 22, FontWeight.w600),
        bodyLarge: _s(16, 26, FontWeight.w400),
        bodyMedium: _s(14, 22, FontWeight.w400),
        bodySmall: _s(12, 18, FontWeight.w400),
        labelLarge: _s(14, 20, FontWeight.w600),
        labelMedium: _s(12, 18, FontWeight.w600),
        labelSmall: _s(12, 16, FontWeight.w500),
      ).apply(
        bodyColor: _scheme.onSurface,
        displayColor: _scheme.onSurface,
      );

  static OutlineInputBorder _border(Color color, [double width = 1]) =>
      OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppRadius.md),
        borderSide: BorderSide(color: color, width: width),
      );

  static ThemeData light() {
    final textTheme = _textTheme();
    return ThemeData(
      useMaterial3: true,
      colorScheme: _scheme,
      scaffoldBackgroundColor: background,
      textTheme: textTheme,
      extensions: const [StatusColors.light],
      appBarTheme: AppBarTheme(
        backgroundColor: background,
        foregroundColor: _scheme.onSurface,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleTextStyle: textTheme.titleLarge,
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: const Size(64, AppSpacing.minTouchTarget),
          shape: const StadiumBorder(),
          textStyle: textTheme.labelLarge,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          minimumSize: const Size(64, AppSpacing.minTouchTarget),
          shape: const StadiumBorder(),
          side: BorderSide(color: _scheme.outline),
          textStyle: textTheme.labelLarge,
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          minimumSize: const Size(64, AppSpacing.minTouchTarget),
          shape: const StadiumBorder(),
          textStyle: textTheme.labelLarge,
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: _scheme.surface,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.s2,
          vertical: AppSpacing.s2,
        ),
        border: _border(_scheme.outline),
        enabledBorder: _border(_scheme.outline),
        focusedBorder: _border(_scheme.primary, 2),
        errorBorder: _border(_scheme.error),
        focusedErrorBorder: _border(_scheme.error, 2),
        disabledBorder: _border(_scheme.outlineVariant),
      ),
      cardTheme: CardThemeData(
        color: _scheme.surface,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.lg),
          side: BorderSide(color: _scheme.outlineVariant),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: _scheme.surfaceContainer,
        indicatorColor: _scheme.secondaryContainer,
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: _scheme.inverseSurface,
        contentTextStyle:
            textTheme.bodyMedium?.copyWith(color: _scheme.onInverseSurface),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }
}