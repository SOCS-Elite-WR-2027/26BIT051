import 'package:material_ui/material_ui.dart';

class AppTheme {
  // Logo-matched blue palette
  static const Color primary = Color(0xFF015C8B);
  static const Color secondary = Color(0xFF018CB7);
  static const Color tertiary = Color(0xFF2AA7D6);

  static const double radius = 20;

  static ThemeData get light {
    final scheme = ColorScheme.fromSeed(
      seedColor: primary,
      brightness: Brightness.light,
    ).copyWith(
      primary: primary,
      secondary: secondary,
      tertiary: tertiary,
      surface: const Color(0xFFF5F9FC),
      onSurface: const Color(0xFF102A3A),
      onSurfaceVariant: const Color(0xFF4A6272),
      surfaceContainerLow: Colors.white.withValues(alpha: 0.78),
      outline: const Color(0xFFB9D3E2),
    );
    return _base(scheme);
  }

  static ThemeData get dark {
    final scheme = ColorScheme.fromSeed(
      seedColor: primary,
      brightness: Brightness.dark,
    ).copyWith(
      primary: const Color(0xFF6CC7F0),
      secondary: const Color(0xFF8EDAF5),
      tertiary: const Color(0xFFA7E6FA),
      surface: const Color(0xFF0D1820),
      onSurface: const Color(0xFFE5F1F8),
      onSurfaceVariant: const Color(0xFFB6CAD6),
      surfaceContainerLow: Colors.white.withValues(alpha: 0.06),
      outline: const Color(0xFF345066),
    );
    return _base(scheme);
  }

  static ThemeData _base(ColorScheme scheme) {
    final isDark = scheme.brightness == Brightness.dark;
    final base = ThemeData(brightness: scheme.brightness).textTheme;
    final textTheme = base.copyWith(
      headlineMedium: base.headlineMedium?.copyWith(fontWeight: FontWeight.w700, color: scheme.onSurface, letterSpacing: -0.2),
      headlineSmall: base.headlineSmall?.copyWith(fontWeight: FontWeight.w700, color: scheme.onSurface, letterSpacing: -0.2),
      titleLarge: base.titleLarge?.copyWith(fontWeight: FontWeight.w700, color: scheme.onSurface),
      titleMedium: base.titleMedium?.copyWith(fontWeight: FontWeight.w600, color: scheme.onSurface),
      titleSmall: base.titleSmall?.copyWith(fontWeight: FontWeight.w600, color: scheme.onSurface),
      bodyLarge: base.bodyLarge?.copyWith(color: scheme.onSurfaceVariant, height: 1.45),
      bodyMedium: base.bodyMedium?.copyWith(color: scheme.onSurfaceVariant, height: 1.45),
      bodySmall: base.bodySmall?.copyWith(color: scheme.onSurfaceVariant, height: 1.4),
      labelMedium: base.labelMedium?.copyWith(fontWeight: FontWeight.w600, letterSpacing: 0.2),
    );

    final roundedShape = RoundedRectangleBorder(borderRadius: BorderRadius.circular(radius));

    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: scheme.surface,
      textTheme: textTheme,
      appBarTheme: AppBarTheme(
        centerTitle: false,
        backgroundColor: Colors.transparent,
        foregroundColor: scheme.onSurface,
        elevation: 0,
        scrolledUnderElevation: 0,
        titleTextStyle: textTheme.titleLarge,
      ),
      cardTheme: CardThemeData(
        elevation: 0,
        margin: EdgeInsets.zero,
        color: isDark ? Colors.white.withValues(alpha: 0.06) : Colors.white.withValues(alpha: 0.78),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radius),
          side: BorderSide(color: isDark ? Colors.white.withValues(alpha: 0.10) : Colors.white.withValues(alpha: 0.90)),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: isDark ? const Color(0xFF12212B) : Colors.white.withValues(alpha: 0.95),
        indicatorColor: scheme.primary.withValues(alpha: 0.14),
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
        iconTheme: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return IconThemeData(color: selected ? scheme.primary : scheme.onSurfaceVariant);
        }),
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return TextStyle(fontSize: 12, fontWeight: selected ? FontWeight.w700 : FontWeight.w500, color: selected ? scheme.primary : scheme.onSurfaceVariant);
        }),
      ),
      navigationRailTheme: NavigationRailThemeData(
        backgroundColor: isDark ? const Color(0xFF12212B) : Colors.white.withValues(alpha: 0.95),
        indicatorColor: scheme.primary.withValues(alpha: 0.14),
        selectedIconTheme: IconThemeData(color: scheme.primary),
        unselectedIconTheme: IconThemeData(color: scheme.onSurfaceVariant),
        selectedLabelTextStyle: TextStyle(color: scheme.primary, fontWeight: FontWeight.w700),
        unselectedLabelTextStyle: TextStyle(color: scheme.onSurfaceVariant, fontWeight: FontWeight.w500),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: scheme.primary,
          foregroundColor: isDark ? const Color(0xFF002F45) : Colors.white,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          textStyle: const TextStyle(fontWeight: FontWeight.w600),
        ),
      ),
      listTileTheme: ListTileThemeData(
        shape: roundedShape,
        iconColor: scheme.primary,
        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: isDark ? Colors.white.withValues(alpha: 0.06) : Colors.white.withValues(alpha: 0.84),
        hintStyle: TextStyle(color: scheme.onSurfaceVariant),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: BorderSide(color: scheme.outline.withValues(alpha: 0.2))),
        enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: BorderSide(color: scheme.outline.withValues(alpha: 0.15))),
        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: BorderSide(color: scheme.primary, width: 1.4)),
      ),
      dividerTheme: DividerThemeData(color: scheme.outline.withValues(alpha: 0.15), thickness: 1),
    );
  }
}
