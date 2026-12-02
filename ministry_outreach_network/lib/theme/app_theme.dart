import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  static const Color brandRed = Color(0xFFE4002B);
  static const Color brandGreen = Color(0xFF319966);
  static const Color white = Color(0xFFFFFFFF);
  static const Color ink = Color(0xFF231F20);
  static const Color grey = Color(0xFFCCCCCC);
  static const Color page = Color(0xFFF5F5F5);
  static const Color inkMuted = Color(0xFF6B6667);
  static const Color line = Color(0xFFE0E0E0);
}

class AppTheme {
  AppTheme._();

  static const ColorScheme colorScheme = ColorScheme(
    brightness: Brightness.light,
    primary: AppColors.brandRed,
    onPrimary: AppColors.white,
    primaryContainer: Color(0xFFFDE6EA),
    onPrimaryContainer: AppColors.brandRed,
    secondary: AppColors.brandGreen,
    onSecondary: AppColors.white,
    secondaryContainer: Color(0xFFE3F3EB),
    onSecondaryContainer: Color(0xFF1F6B45),
    surface: AppColors.white,
    onSurface: AppColors.ink,
    onSurfaceVariant: AppColors.inkMuted,
    surfaceContainerLowest: AppColors.white,
    surfaceContainerLow: Color(0xFFFAFAFA),
    surfaceContainer: AppColors.page,
    surfaceContainerHigh: Color(0xFFEEEEEE),
    surfaceContainerHighest: Color(0xFFE6E6E6),
    outline: Color(0xFF9E9A9B),
    outlineVariant: AppColors.line,
    error: AppColors.brandRed,
    onError: AppColors.white,
    errorContainer: Color(0xFFFDE6EA),
    onErrorContainer: AppColors.brandRed,
  );

  /*static ThemeData get light {
    const ColorScheme scheme = colorScheme;
    final Typography typography = Typography.material2021();
    final TextTheme text = typography.englishLike;

    final RoundedRectangleBorder rounded12 = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(12),
    );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      colorScheme: scheme,
      textTheme: text,
      cardColor: AppColors.grey,
      scaffoldBackgroundColor: AppColors.page,
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.white,
        foregroundColor: AppColors.ink,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 1,
        shadowColor: Colors.black26,
        titleTextStyle: text.titleLarge,
      ),
      cardTheme: CardThemeData(
        color: AppColors.white,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: AppColors.line),
        ),
        clipBehavior: Clip.antiAlias,
      ),
      chipTheme: ChipThemeData(
        backgroundColor: AppColors.white,
        selectedColor: scheme.secondaryContainer,
        checkmarkColor: AppColors.brandGreen,
        side: const BorderSide(color: AppColors.line),
        shape: rounded12,
        labelStyle: text.labelLarge,
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: AppColors.brandRed,
          foregroundColor: AppColors.white,
          minimumSize: const Size(0, 48),
          padding: const EdgeInsets.symmetric(horizontal: 20),
          shape: rounded12,
          textStyle: text.labelLarge,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.ink,
          side: const BorderSide(color: AppColors.grey),
          minimumSize: const Size(0, 48),
          padding: const EdgeInsets.symmetric(horizontal: 20),
          shape: rounded12,
          textStyle: text.labelLarge,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          minimumSize: const Size(0, 48),
          shape: rounded12,
          textStyle: text.labelLarge,
        ),
      ),
      searchBarTheme: SearchBarThemeData(
        elevation: const WidgetStatePropertyAll(0),
        backgroundColor: const WidgetStatePropertyAll(AppColors.white),
        side: const WidgetStatePropertyAll(BorderSide(color: AppColors.grey)),
        shape: WidgetStatePropertyAll(rounded12),
        padding: const WidgetStatePropertyAll(
          EdgeInsets.symmetric(horizontal: 16),
        ),
        hintStyle: WidgetStatePropertyAll(
          text.bodyLarge?.copyWith(color: AppColors.inkMuted),
        ),
      ),
      sliderTheme: const SliderThemeData(
        showValueIndicator: ShowValueIndicator.onDrag,
        trackHeight: 6,
        inactiveTrackColor: Color(0xFFF3C2CB),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: AppColors.white,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      ),
      dividerTheme: const DividerThemeData(color: AppColors.line, space: 1),
      listTileTheme: ListTileThemeData(
        shape: rounded12,
        iconColor: AppColors.inkMuted,
      ),
    );
  }*/
}
