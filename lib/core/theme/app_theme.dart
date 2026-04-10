import 'package:flutter/material.dart';

/// White canvas, hairline borders, neutral ink. No gradients.
@immutable
class DraftingDeskTheme extends ThemeExtension<DraftingDeskTheme> {
  const DraftingDeskTheme({
    required this.pageBackground,
    required this.gridLine,
    required this.matrixCellIdle,
    required this.matrixCellOver,
    required this.cardTint,
  });

  final Color pageBackground;
  final Color gridLine;
  final Color matrixCellIdle;
  final Color matrixCellOver;
  final Color cardTint;

  static const DraftingDeskTheme light = DraftingDeskTheme(
    pageBackground: Color(0xFFF7F6F4),
    gridLine: Color(0xFFE4E4E7),
    matrixCellIdle: Color(0xFFFFFFFF),
    matrixCellOver: Color(0xFFF8FAFC),
    cardTint: Color(0x101E3A5F),
  );

  static const DraftingDeskTheme dark = DraftingDeskTheme(
    pageBackground: Color(0xFF0C0C0E),
    gridLine: Color(0xFF3F3F46),
    matrixCellIdle: Color(0xFF18181B),
    matrixCellOver: Color(0xFF27272A),
    cardTint: Color(0x22FAFAFA),
  );

  @override
  DraftingDeskTheme copyWith({
    Color? pageBackground,
    Color? gridLine,
    Color? matrixCellIdle,
    Color? matrixCellOver,
    Color? cardTint,
  }) {
    return DraftingDeskTheme(
      pageBackground: pageBackground ?? this.pageBackground,
      gridLine: gridLine ?? this.gridLine,
      matrixCellIdle: matrixCellIdle ?? this.matrixCellIdle,
      matrixCellOver: matrixCellOver ?? this.matrixCellOver,
      cardTint: cardTint ?? this.cardTint,
    );
  }

  @override
  ThemeExtension<DraftingDeskTheme> lerp(
    ThemeExtension<DraftingDeskTheme>? other,
    double t,
  ) {
    if (other is! DraftingDeskTheme) return this;
    return DraftingDeskTheme(
      pageBackground: Color.lerp(pageBackground, other.pageBackground, t)!,
      gridLine: Color.lerp(gridLine, other.gridLine, t)!,
      matrixCellIdle: Color.lerp(matrixCellIdle, other.matrixCellIdle, t)!,
      matrixCellOver: Color.lerp(matrixCellOver, other.matrixCellOver, t)!,
      cardTint: Color.lerp(cardTint, other.cardTint, t)!,
    );
  }
}

const _line = Color(0xFFE4E4E7);
const _ink = Color(0xFF18181B);
const _muted = Color(0xFF71717A);

/// Muted blue for accents (buttons, icons) — calmer than pure black.
const _accent = Color(0xFF1E3A5F);

ThemeData buildLightTheme() {
  const colorScheme = ColorScheme(
    brightness: Brightness.light,
    primary: _accent,
    onPrimary: Color(0xFFFFFFFF),
    primaryContainer: Color(0xFFE8EEF5),
    onPrimaryContainer: _accent,
    secondary: _muted,
    onSecondary: Color(0xFFFFFFFF),
    secondaryContainer: Color(0xFFF4F4F5),
    onSecondaryContainer: _ink,
    tertiary: Color(0xFF52525B),
    onTertiary: Color(0xFFFFFFFF),
    error: Color(0xFFDC2626),
    onError: Color(0xFFFFFFFF),
    surface: Color(0xFFFFFBF9),
    onSurface: _ink,
    onSurfaceVariant: _muted,
    outline: _line,
    outlineVariant: Color(0xFFF4F4F5),
    shadow: Color(0x1A000000),
    scrim: Color(0x66000000),
    inverseSurface: _ink,
    onInverseSurface: Color(0xFFF4F4F5),
    inversePrimary: Color(0xFFA1A1AA),
    surfaceTint: Colors.transparent,
    surfaceContainerHighest: Color(0xFFF4F4F5),
    surfaceContainerHigh: Color(0xFFFAFAFA),
    surfaceContainer: Color(0xFFFFFFFF),
    surfaceContainerLow: Color(0xFFFFFFFF),
    surfaceContainerLowest: Color(0xFFFFFFFF),
    surfaceDim: Color(0xFFF4F4F5),
    surfaceBright: Color(0xFFFFFFFF),
  );

  final base = ThemeData(useMaterial3: true, colorScheme: colorScheme);
  // Use system fonts to avoid runtime font fetching issues (can cause a blank screen on some devices).
  final textThemeBase = base.textTheme.apply(
    bodyColor: colorScheme.onSurface,
    displayColor: colorScheme.onSurface,
  );
  final textTheme = textThemeBase.copyWith(
    bodySmall: textThemeBase.bodySmall?.copyWith(
      fontFeatures: const [FontFeature.tabularFigures()],
    ),
    bodyMedium: textThemeBase.bodyMedium?.copyWith(
      fontFeatures: const [FontFeature.tabularFigures()],
    ),
    titleSmall: textThemeBase.titleSmall?.copyWith(
      fontFeatures: const [FontFeature.tabularFigures()],
    ),
    titleMedium: textThemeBase.titleMedium?.copyWith(
      fontFeatures: const [FontFeature.tabularFigures()],
    ),
    titleLarge: textThemeBase.titleLarge?.copyWith(
      fontFeatures: const [FontFeature.tabularFigures()],
    ),
    headlineMedium: textThemeBase.headlineMedium?.copyWith(
      fontFeatures: const [FontFeature.tabularFigures()],
    ),
  );

  return ThemeData(
    useMaterial3: true,
    colorScheme: colorScheme,
    extensions: const [DraftingDeskTheme.light],
    scaffoldBackgroundColor: Colors.transparent,
    textTheme: textTheme,
    dividerTheme: const DividerThemeData(color: _line, thickness: 1, space: 1),
    appBarTheme: AppBarTheme(
      centerTitle: false,
      elevation: 0,
      scrolledUnderElevation: 0,
      toolbarHeight: 56,
      backgroundColor: colorScheme.surface,
      foregroundColor: colorScheme.onSurface,
      surfaceTintColor: Colors.transparent,
      shape: const Border(bottom: BorderSide(color: _line, width: 1)),
      titleTextStyle: TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.2,
        color: colorScheme.onSurface,
      ),
    ),
    tabBarTheme: TabBarThemeData(
      dividerColor: Colors.transparent,
      indicatorSize: TabBarIndicatorSize.label,
      labelColor: colorScheme.onSurface,
      unselectedLabelColor: colorScheme.onSurfaceVariant,
      labelStyle: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
      unselectedLabelStyle: const TextStyle(
        fontWeight: FontWeight.w500,
        fontSize: 14,
      ),
      indicator: UnderlineTabIndicator(
        borderSide: BorderSide(color: colorScheme.onSurface, width: 2),
      ),
    ),
    cardTheme: CardThemeData(
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 12),
      color: colorScheme.surface,
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: colorScheme.outline.withValues(alpha: 0.85)),
      ),
    ),
    listTileTheme: ListTileThemeData(
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    ),
    dialogTheme: DialogThemeData(
      backgroundColor: Colors.white,
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: const BorderSide(color: _line),
      ),
      titleTextStyle: TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.w600,
        color: colorScheme.onSurface,
      ),
    ),
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: colorScheme.surface,
      foregroundColor: colorScheme.onSurface,
      elevation: 0,
      focusElevation: 0,
      hoverElevation: 0,
      highlightElevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: colorScheme.outline),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: colorScheme.surface,
      contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
      hintStyle: TextStyle(
        color: colorScheme.onSurfaceVariant.withValues(alpha: 0.7),
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: colorScheme.outline),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: colorScheme.outline),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: _accent, width: 1.5),
      ),
    ),
    segmentedButtonTheme: SegmentedButtonThemeData(
      style: ButtonStyle(
        padding: const WidgetStatePropertyAll(
          EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        ),
        side: WidgetStatePropertyAll(BorderSide(color: colorScheme.outline)),
        shape: WidgetStatePropertyAll(
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        ),
      ),
    ),
    chipTheme: ChipThemeData(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(999),
        side: BorderSide(color: colorScheme.outline),
      ),
      backgroundColor: colorScheme.surface,
      labelStyle: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500),
    ),
  );
}

ThemeData buildDarkTheme() {
  const colorScheme = ColorScheme(
    brightness: Brightness.dark,
    primary: Color(0xFFFAFAFA),
    onPrimary: Color(0xFF18181B),
    primaryContainer: Color(0xFF3F3F46),
    onPrimaryContainer: Color(0xFFFAFAFA),
    secondary: Color(0xFFA1A1AA),
    onSecondary: Color(0xFF18181B),
    secondaryContainer: Color(0xFF3F3F46),
    onSecondaryContainer: Color(0xFFFAFAFA),
    tertiary: Color(0xFFD4D4D8),
    onTertiary: Color(0xFF18181B),
    error: Color(0xFFF87171),
    onError: Color(0xFF18181B),
    surface: Color(0xFF0C0C0E),
    onSurface: Color(0xFFFAFAFA),
    onSurfaceVariant: Color(0xFFA1A1AA),
    outline: Color(0xFF3F3F46),
    outlineVariant: Color(0xFF27272A),
    shadow: Color(0x66000000),
    scrim: Color(0x99000000),
    inverseSurface: Color(0xFFFAFAFA),
    onInverseSurface: Color(0xFF18181B),
    inversePrimary: Color(0xFF52525B),
    surfaceTint: Colors.transparent,
    surfaceContainerHighest: Color(0xFF27272A),
    surfaceContainerHigh: Color(0xFF1F1F23),
    surfaceContainer: Color(0xFF18181B),
    surfaceContainerLow: Color(0xFF141416),
    surfaceContainerLowest: Color(0xFF0C0C0E),
    surfaceDim: Color(0xFF0C0C0E),
    surfaceBright: Color(0xFF27272A),
  );

  final base = ThemeData(
    useMaterial3: true,
    colorScheme: colorScheme,
    brightness: Brightness.dark,
  );
  // Use system fonts to avoid runtime font fetching issues.
  final textThemeBase = base.textTheme.apply(
    bodyColor: colorScheme.onSurface,
    displayColor: colorScheme.onSurface,
  );
  final textTheme = textThemeBase.copyWith(
    bodySmall: textThemeBase.bodySmall?.copyWith(
      fontFeatures: const [FontFeature.tabularFigures()],
    ),
    bodyMedium: textThemeBase.bodyMedium?.copyWith(
      fontFeatures: const [FontFeature.tabularFigures()],
    ),
    titleSmall: textThemeBase.titleSmall?.copyWith(
      fontFeatures: const [FontFeature.tabularFigures()],
    ),
    titleMedium: textThemeBase.titleMedium?.copyWith(
      fontFeatures: const [FontFeature.tabularFigures()],
    ),
    titleLarge: textThemeBase.titleLarge?.copyWith(
      fontFeatures: const [FontFeature.tabularFigures()],
    ),
    headlineMedium: textThemeBase.headlineMedium?.copyWith(
      fontFeatures: const [FontFeature.tabularFigures()],
    ),
  );

  return ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    colorScheme: colorScheme,
    extensions: const [DraftingDeskTheme.dark],
    scaffoldBackgroundColor: Colors.transparent,
    textTheme: textTheme,
    dividerTheme: DividerThemeData(
      color: colorScheme.outline.withValues(alpha: 0.6),
      thickness: 1,
      space: 1,
    ),
    appBarTheme: AppBarTheme(
      centerTitle: false,
      elevation: 0,
      scrolledUnderElevation: 0,
      toolbarHeight: 56,
      backgroundColor: colorScheme.surface,
      foregroundColor: colorScheme.onSurface,
      surfaceTintColor: Colors.transparent,
      shape: Border(
        bottom: BorderSide(
          color: colorScheme.outline.withValues(alpha: 0.7),
          width: 1,
        ),
      ),
      titleTextStyle: TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.w600,
        color: colorScheme.onSurface,
      ),
    ),
    tabBarTheme: TabBarThemeData(
      dividerColor: Colors.transparent,
      indicatorSize: TabBarIndicatorSize.label,
      labelColor: colorScheme.onSurface,
      unselectedLabelColor: colorScheme.onSurfaceVariant,
      indicator: UnderlineTabIndicator(
        borderSide: BorderSide(color: colorScheme.onSurface, width: 2),
      ),
    ),
    cardTheme: CardThemeData(
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 12),
      color: colorScheme.surfaceContainer,
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: colorScheme.outline.withValues(alpha: 0.6)),
      ),
    ),
    listTileTheme: ListTileThemeData(
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    ),
    dialogTheme: DialogThemeData(
      backgroundColor: colorScheme.surfaceContainer,
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: colorScheme.outline),
      ),
    ),
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: colorScheme.surface,
      foregroundColor: colorScheme.onSurface,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: colorScheme.outline),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: colorScheme.surfaceContainerHighest,
      contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: colorScheme.outline),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: colorScheme.outline),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: colorScheme.primary, width: 1.5),
      ),
    ),
    segmentedButtonTheme: SegmentedButtonThemeData(
      style: ButtonStyle(
        padding: const WidgetStatePropertyAll(
          EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        ),
        side: WidgetStatePropertyAll(BorderSide(color: colorScheme.outline)),
        shape: WidgetStatePropertyAll(
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        ),
      ),
    ),
    chipTheme: ChipThemeData(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(999),
        side: BorderSide(color: colorScheme.outline),
      ),
    ),
  );
}
