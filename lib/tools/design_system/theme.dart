// Flutter Boot Design System — separated module.
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/foundation.dart';

// ============================================================================
// 1. COLOR PALETTE, PRESETS & ADAPTIVE SEMANTIC TOKENS
// ============================================================================

class BootColors {
  BootColors._();

  // Bootstrap 5 Semantic Colors
  static const Color primary = Color(0xFF0D6EFD);
  static const Color secondary = Color(0xFF6C757D);
  static const Color success = Color(0xFF198754);
  static const Color danger = Color(0xFFDC3545);
  static const Color warning = Color(0xFFFFC107);
  static const Color info = Color(0xFF0DCAF0);
  static const Color light = Color(0xFFF8F9FA);
  static const Color dark = Color(0xFF212529);

  // Curated Brand Presets for Instant Project Customization
  static const Color indigo = Color(0xFF4F46E5);
  static const Color teal = Color(0xFF336666);
  static const Color emerald = Color(0xFF10B981);
  static const Color rose = Color(0xFFE11D48);
  static const Color amber = Color(0xFFD97706);
  static const Color slate = Color(0xFF334155);
  static const Color royalPurple = Color(0xFF7C3AED);

  // Neutral Grays
  static const Color white = Color(0xFFFFFFFF);
  static const Color gray100 = Color(0xFFF8F9FA);
  static const Color gray200 = Color(0xFFE9ECEF);
  static const Color gray300 = Color(0xFFDEE2E6);
  static const Color gray400 = Color(0xFFCED4DA);
  static const Color gray500 = Color(0xFFADB5BD);
  static const Color gray600 = Color(0xFF6C757D);
  static const Color gray700 = Color(0xFF495057);
  static const Color gray800 = Color(0xFF343A40);
  static const Color gray900 = Color(0xFF212529);
  static const Color black = Color(0xFF000000);

  // Light Mode Subtle Background Tints (Alerts & Highlights)
  static const Color primarySubtle = Color(0xFFCFE2FF);
  static const Color secondarySubtle = Color(0xFFE2E3E5);
  static const Color successSubtle = Color(0xFFD1E7DD);
  static const Color dangerSubtle = Color(0xFFF8D7DA);
  static const Color warningSubtle = Color(0xFFFFF3CD);
  static const Color infoSubtle = Color(0xFFCFF4FC);

  // Dark Mode Subtle Background Tints
  static const Color primarySubtleDark = Color(0xFF052C65);
  static const Color secondarySubtleDark = Color(0xFF2B2F32);
  static const Color successSubtleDark = Color(0xFF0A3622);
  static const Color dangerSubtleDark = Color(0xFF58151C);
  static const Color warningSubtleDark = Color(0xFF664D03);
  static const Color infoSubtleDark = Color(0xFF055160);
}

enum BootSize { sm, md, lg }

enum BootVariant {
  primary,
  secondary,
  success,
  danger,
  warning,
  info,
  light,
  dark,
}

extension BootVariantResolver on BootVariant {
  /// Resolves solid variant color (respecting active primary color if available)
  Color color([BuildContext? context]) {
    final isDark =
        context != null && Theme.of(context).brightness == Brightness.dark;
    switch (this) {
      case BootVariant.primary:
        return context != null
            ? Theme.of(context).colorScheme.primary
            : BootColors.primary;
      case BootVariant.secondary:
        return BootColors.secondary;
      case BootVariant.success:
        return isDark ? const Color(0xFF34D399) : BootColors.success;
      case BootVariant.danger:
        return isDark ? const Color(0xFFF87171) : BootColors.danger;
      case BootVariant.warning:
        return isDark ? const Color(0xFFFBBF24) : BootColors.warning;
      case BootVariant.info:
        return isDark ? const Color(0xFF38BDF8) : BootColors.info;
      case BootVariant.light:
        return BootColors.light;
      case BootVariant.dark:
        return BootColors.dark;
    }
  }

  /// Contrasting foreground text/icon color for solid backgrounds
  Color onColor([BuildContext? context]) {
    final isDark =
        context != null && Theme.of(context).brightness == Brightness.dark;
    switch (this) {
      case BootVariant.warning:
      case BootVariant.info:
      case BootVariant.light:
        return BootColors.dark;
      case BootVariant.success:
      case BootVariant.danger:
        return isDark ? BootColors.dark : BootColors.white;
      default:
        return BootColors.white;
    }
  }

  /// Theme-aware subtle container tint (used for Alerts & Soft Badges)
  Color subtleColor(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    switch (this) {
      case BootVariant.primary:
        return isDark ? BootColors.primarySubtleDark : BootColors.primarySubtle;
      case BootVariant.secondary:
        return isDark
            ? BootColors.secondarySubtleDark
            : BootColors.secondarySubtle;
      case BootVariant.success:
        return isDark ? BootColors.successSubtleDark : BootColors.successSubtle;
      case BootVariant.danger:
        return isDark ? BootColors.dangerSubtleDark : BootColors.dangerSubtle;
      case BootVariant.warning:
        return isDark ? BootColors.warningSubtleDark : BootColors.warningSubtle;
      case BootVariant.info:
        return isDark ? BootColors.infoSubtleDark : BootColors.infoSubtle;
      case BootVariant.light:
        return isDark ? BootColors.gray800 : BootColors.gray100;
      case BootVariant.dark:
        return isDark ? BootColors.gray900 : BootColors.gray300;
    }
  }

  /// Theme-aware emphasis text color for subtle containers
  Color subtleTextColor(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    switch (this) {
      case BootVariant.primary:
        return isDark ? const Color(0xFF9EC5FE) : const Color(0xFF052C65);
      case BootVariant.secondary:
        return isDark ? const Color(0xFFCED4DA) : const Color(0xFF2B2F32);
      case BootVariant.success:
        return isDark ? const Color(0xFFA3CFBB) : const Color(0xFF0A3622);
      case BootVariant.danger:
        return isDark ? const Color(0xFFF1AEB5) : const Color(0xFF58151C);
      case BootVariant.warning:
        return isDark ? const Color(0xFFFFE69C) : const Color(0xFF664D03);
      case BootVariant.info:
        return isDark ? const Color(0xFF9EEAF9) : const Color(0xFF055160);
      case BootVariant.light:
        return isDark ? BootColors.gray200 : BootColors.gray700;
      case BootVariant.dark:
        return isDark ? BootColors.gray100 : BootColors.gray900;
    }
  }
}

// ============================================================================
// 2. THEME EXTENSION (Custom Semantic Tokens for Light & Dark Mode)
// ============================================================================

@immutable
class AppBrandColors extends ThemeExtension<AppBrandColors> {
  final Color success;
  final Color onSuccess;
  final Color warning;
  final Color onWarning;
  final Color info;
  final Color onInfo;
  final Color danger;
  final Color onDanger;
  final Color cardBg;
  final Color cardBorder;
  final Color subtleBg;
  final Color mutedText;

  const AppBrandColors({
    required this.success,
    required this.onSuccess,
    required this.warning,
    required this.onWarning,
    required this.info,
    required this.onInfo,
    required this.danger,
    required this.onDanger,
    required this.cardBg,
    required this.cardBorder,
    required this.subtleBg,
    required this.mutedText,
  });

  factory AppBrandColors.light() => const AppBrandColors(
    success: BootColors.success,
    onSuccess: BootColors.white,
    warning: BootColors.warning,
    onWarning: BootColors.dark,
    info: BootColors.info,
    onInfo: BootColors.dark,
    danger: BootColors.danger,
    onDanger: BootColors.white,
    cardBg: BootColors.white,
    cardBorder: BootColors.gray300,
    subtleBg: BootColors.gray100,
    mutedText: BootColors.gray600,
  );

  factory AppBrandColors.dark() => const AppBrandColors(
    success: Color(0xFF34D399),
    onSuccess: Color(0xFF064E3B),
    warning: Color(0xFFFBBF24),
    onWarning: Color(0xFF451A03),
    info: Color(0xFF38BDF8),
    onInfo: Color(0xFF0C4A6E),
    danger: Color(0xFFF87171),
    onDanger: Color(0xFF450A0A),
    cardBg: Color(0xFF181B23),
    cardBorder: Color(0xFF2E3440),
    subtleBg: Color(0xFF1E222A),
    mutedText: BootColors.gray500,
  );

  @override
  AppBrandColors copyWith({
    Color? success,
    Color? onSuccess,
    Color? warning,
    Color? onWarning,
    Color? info,
    Color? onInfo,
    Color? danger,
    Color? onDanger,
    Color? cardBg,
    Color? cardBorder,
    Color? subtleBg,
    Color? mutedText,
  }) {
    return AppBrandColors(
      success: success ?? this.success,
      onSuccess: onSuccess ?? this.onSuccess,
      warning: warning ?? this.warning,
      onWarning: onWarning ?? this.onWarning,
      info: info ?? this.info,
      onInfo: onInfo ?? this.onInfo,
      danger: danger ?? this.danger,
      onDanger: onDanger ?? this.onDanger,
      cardBg: cardBg ?? this.cardBg,
      cardBorder: cardBorder ?? this.cardBorder,
      subtleBg: subtleBg ?? this.subtleBg,
      mutedText: mutedText ?? this.mutedText,
    );
  }

  @override
  AppBrandColors lerp(ThemeExtension<AppBrandColors>? other, double t) {
    if (other is! AppBrandColors) return this;
    return AppBrandColors(
      success: Color.lerp(success, other.success, t)!,
      onSuccess: Color.lerp(onSuccess, other.onSuccess, t)!,
      warning: Color.lerp(warning, other.warning, t)!,
      onWarning: Color.lerp(onWarning, other.onWarning, t)!,
      info: Color.lerp(info, other.info, t)!,
      onInfo: Color.lerp(onInfo, other.onInfo, t)!,
      danger: Color.lerp(danger, other.danger, t)!,
      onDanger: Color.lerp(onDanger, other.onDanger, t)!,
      cardBg: Color.lerp(cardBg, other.cardBg, t)!,
      cardBorder: Color.lerp(cardBorder, other.cardBorder, t)!,
      subtleBg: Color.lerp(subtleBg, other.subtleBg, t)!,
      mutedText: Color.lerp(mutedText, other.mutedText, t)!,
    );
  }
}

// ============================================================================
// 3. UNIVERSAL THEME BUILDER & LIVE THEME CONTROLLER
// ============================================================================

class BootTheme {
  BootTheme._();

  static ThemeData light({
    Color primary = BootColors.primary,
    Color? secondary,
    String? fontFamily,
    double borderRadius = 8.0,
  }) {
    final scheme = ColorScheme.fromSeed(
      seedColor: primary,
      brightness: Brightness.light,
      primary: primary,
      secondary: secondary,
      surface: BootColors.white,
    );

    return _build(
      colorScheme: scheme,
      brand: AppBrandColors.light(),
      scaffoldBg: BootColors.gray100,
      cardBg: BootColors.white,
      fontFamily: fontFamily,
      borderRadius: borderRadius,
      overlayStyle: SystemUiOverlayStyle.dark,
    );
  }

  static ThemeData dark({
    Color primary = BootColors.primary,
    Color? secondary,
    String? fontFamily,
    double borderRadius = 8.0,
  }) {
    final scheme = ColorScheme.fromSeed(
      seedColor: primary,
      brightness: Brightness.dark,
      secondary: secondary,
      surface: const Color(0xFF161920),
    );

    return _build(
      colorScheme: scheme,
      brand: AppBrandColors.dark(),
      scaffoldBg: const Color(0xFF0F1117),
      cardBg: const Color(0xFF181B23),
      fontFamily: fontFamily,
      borderRadius: borderRadius,
      overlayStyle: SystemUiOverlayStyle.light,
    );
  }

  static ThemeData _build({
    required ColorScheme colorScheme,
    required AppBrandColors brand,
    required Color scaffoldBg,
    required Color cardBg,
    required String? fontFamily,
    required double borderRadius,
    required SystemUiOverlayStyle overlayStyle,
  }) {
    final isDark = colorScheme.brightness == Brightness.dark;
    final radius = BorderRadius.circular(borderRadius);

    return ThemeData(
      useMaterial3: true,
      brightness: colorScheme.brightness,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: scaffoldBg,
      fontFamily: fontFamily,
      dividerColor: brand.cardBorder,
      extensions: [brand],
      appBarTheme: AppBarTheme(
        backgroundColor: cardBg,
        foregroundColor: colorScheme.onSurface,
        elevation: 0,
        scrolledUnderElevation: 1,
        centerTitle: false,
        systemOverlayStyle: overlayStyle,
        titleTextStyle: TextStyle(
          fontFamily: fontFamily,
          fontSize: 18,
          fontWeight: FontWeight.w600,
          color: colorScheme.onSurface,
        ),
      ),
      cardTheme: CardThemeData(
        color: cardBg,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: radius,
          side: BorderSide(color: brand.cardBorder),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: colorScheme.primary,
          foregroundColor: colorScheme.onPrimary,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
          shape: RoundedRectangleBorder(borderRadius: radius),
          textStyle: TextStyle(
            fontFamily: fontFamily,
            fontSize: 15,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: colorScheme.primary,
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
          side: BorderSide(color: colorScheme.primary, width: 1.2),
          shape: RoundedRectangleBorder(borderRadius: radius),
          textStyle: TextStyle(
            fontFamily: fontFamily,
            fontSize: 15,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: isDark ? const Color(0xFF1E222D) : BootColors.white,
        isDense: true,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 13,
        ),
        border: OutlineInputBorder(
          borderRadius: radius,
          borderSide: BorderSide(color: brand.cardBorder),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: radius,
          borderSide: BorderSide(color: brand.cardBorder),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: radius,
          borderSide: BorderSide(color: colorScheme.primary, width: 1.6),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: radius,
          borderSide: BorderSide(color: colorScheme.error),
        ),
      ),
      dividerTheme: DividerThemeData(
        color: brand.cardBorder,
        thickness: 1,
        space: 1,
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: cardBg,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(borderRadius + 4),
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: radius),
      ),
    );
  }
}


/// ============================================================
/// CENTRAL THEME CONTROLLER
/// ============================================================

class ThemeController extends ChangeNotifier {
  ThemeMode _themeMode;

  Color _primaryColor;
  double _borderRadius;
  final String? _fontFamily;

  ThemeController({
    ThemeMode initialMode = ThemeMode.system,
    Color initialColor = BootColors.primary,
    double borderRadius = 8.0,
    String? fontFamily,
  }) : _themeMode = initialMode,
       _primaryColor = initialColor,
       _borderRadius = borderRadius,
       _fontFamily = fontFamily;

  // ==========================================================
  // GETTERS
  // ==========================================================

  ThemeMode get themeMode => _themeMode;

  Color get primaryColor => _primaryColor;

  double get borderRadius => _borderRadius;

  String? get fontFamily => _fontFamily;

  ThemeData get lightTheme => BootTheme.light(
    primary: _primaryColor,
    borderRadius: _borderRadius,
    fontFamily: _fontFamily,
  );

  ThemeData get darkTheme => BootTheme.dark(
    primary: _primaryColor,
    borderRadius: _borderRadius,
    fontFamily: _fontFamily,
  );

  // Actual currently displayed brightness.
  bool get isDark {
    if (_themeMode == ThemeMode.dark) return true;
    if (_themeMode == ThemeMode.light) return false;

    return WidgetsBinding.instance.platformDispatcher.platformBrightness ==
        Brightness.dark;
  }

  // ==========================================================
  // THEME MODE
  // ==========================================================

  void setThemeMode(ThemeMode mode) {
    if (_themeMode == mode) return;

    _themeMode = mode;
    notifyListeners();
  }

  // ==========================================================
  // TOGGLE LIGHT / DARK
  // ==========================================================

  void toggleTheme({Brightness? currentBrightness}) {
    final currentlyDark = currentBrightness == null
        ? isDark
        : currentBrightness == Brightness.dark;

    setThemeMode(currentlyDark ? ThemeMode.light : ThemeMode.dark);
  }

  // ==========================================================
  // RESET TO SYSTEM
  // ==========================================================

  void resetToSystem() {
    setThemeMode(ThemeMode.system);
  }

  // ==========================================================
  // CUSTOM PRIMARY COLOR
  // ==========================================================

  void setPrimaryColor(Color color) {
    if (_primaryColor == color) return;

    _primaryColor = color;
    notifyListeners();
  }

  // ==========================================================
  // BORDER RADIUS
  // ==========================================================

  void setBorderRadius(double radius) {
    if (_borderRadius == radius) return;

    _borderRadius = radius;
    notifyListeners();
  }
}

/// ============================================================
/// SINGLE GLOBAL CONTROLLER
/// ============================================================

final themeController = ThemeController();

/// Drop-in AppBar icon button to toggle Light/Dark mode
class ThemeToggleButton extends StatelessWidget {
  final ThemeController? controller;

  const ThemeToggleButton({super.key, this.controller});

  @override
  Widget build(BuildContext context) {
    final ctrl = controller ?? themeController;
    final isDark = context.isDarkMode;

    return IconButton(
      tooltip: isDark ? 'Switch to Light Mode' : 'Switch to Dark Mode',
      icon: Icon(isDark ? Icons.light_mode_rounded : Icons.dark_mode_rounded),
      onPressed: ctrl.toggleTheme,
    );
  }
}

extension BootThemeContextExtension on BuildContext {
  ThemeData get theme => Theme.of(this);
  ColorScheme get colors => Theme.of(this).colorScheme;
  TextTheme get text => Theme.of(this).textTheme;
  AppBrandColors get brandColors =>
      Theme.of(this).extension<AppBrandColors>() ?? AppBrandColors.light();
  bool get isDarkMode => Theme.of(this).brightness == Brightness.dark;
}

/// Backwards-compatible facade for projects that already use `AppTheme.light`
/// and `AppTheme.dark`. Both getters use the single BootTheme builder above.
class AppTheme {
  AppTheme._();

  static ThemeData get light => BootTheme.light();
  static ThemeData get dark => BootTheme.dark();
}
