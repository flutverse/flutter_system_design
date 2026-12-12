import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/foundation.dart';

// ============================================================================
// FLUTTER BOOT THEME - UNIFIED BOOTSTRAP 5 UI + LIGHT/DARK THEME SYSTEM
// ============================================================================
// A single, zero-dependency, drop-in design system & theme engine for Flutter.
// Combines Bootstrap responsive breakpoints, 12-column grids, spacing,
// buttons, alerts, badges, cards, and inputs with a full Light/Dark Material 3
// theme controller that automatically adapts every component to theme changes.
//
// Quick Usage Examples:
//   - App Setup:       theme: themeController.lightTheme, darkTheme: themeController.darkTheme
//   - Toggle Theme:    themeController.toggleTheme() / ThemeToggleButton()
//   - Breakpoints:     context.screen.sm, context.screen.md, context.screen.lg
//   - Theme Access:    context.colors.primary, context.isDarkMode, context.brandColors.success
//   - Grid System:     BootContainer(child: BootRow(children: [BootCol(xs: 12, md: 6, ...)]))
//   - Buttons:         BootButton.primary('Save', onPressed: () {}).lg.pill
//   - Spacing:         BootSpace.gap3, myWidget.p(3), myWidget.px(4)
//   - Typography:      'Heading'.h1, 'Subtitle'.lead, 'Caption'.textMuted
// ============================================================================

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

/// Zero-dependency Live Theme Controller (ChangeNotifier)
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
       // Keep the public parameter names while assigning private fields.
       // ignore: prefer_initializing_formals
       _borderRadius = borderRadius,
       // ignore: prefer_initializing_formals
       _fontFamily = fontFamily;

  ThemeMode get themeMode => _themeMode;
  Color get primaryColor => _primaryColor;
  double get borderRadius => _borderRadius;
  String? get fontFamily => _fontFamily;
  bool get isDark => _themeMode == ThemeMode.dark;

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

  void toggleTheme() {
    _themeMode = _themeMode == ThemeMode.dark
        ? ThemeMode.light
        : ThemeMode.dark;
    notifyListeners();
  }

  void setThemeMode(ThemeMode mode) {
    if (_themeMode == mode) return;
    _themeMode = mode;
    notifyListeners();
  }

  void setPrimaryColor(Color color) {
    if (_primaryColor == color) return;
    _primaryColor = color;
    notifyListeners();
  }

  void setBorderRadius(double radius) {
    if (_borderRadius == radius) return;
    _borderRadius = radius;
    notifyListeners();
  }
}

/// Global ready-to-use singleton controller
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

// ============================================================================
// 4. SCREEN BREAKPOINTS & UNIFIED BUILDCONTEXT EXTENSIONS
// ============================================================================

class BootBreakpoints {
  BootBreakpoints._();

  static const double xs = 0;
  static const double sm = 576;
  static const double md = 768;
  static const double lg = 992;
  static const double xl = 1200;
  static const double xxl = 1400;
}

class BootScreen {
  final BuildContext context;

  const BootScreen(this.context);

  double get width => MediaQuery.sizeOf(context).width;
  double get height => MediaQuery.sizeOf(context).height;

  // Bootstrap min-width breakpoint checks
  bool get xs => width < BootBreakpoints.sm;
  bool get sm => width >= BootBreakpoints.sm;
  bool get md => width >= BootBreakpoints.md;
  bool get lg => width >= BootBreakpoints.lg;
  bool get xl => width >= BootBreakpoints.xl;
  bool get xxl => width >= BootBreakpoints.xxl;

  // Exact single-tier checks
  bool get onlyXs => width < BootBreakpoints.sm;
  bool get onlySm => width >= BootBreakpoints.sm && width < BootBreakpoints.md;
  bool get onlyMd => width >= BootBreakpoints.md && width < BootBreakpoints.lg;
  bool get onlyLg => width >= BootBreakpoints.lg && width < BootBreakpoints.xl;
  bool get onlyXl => width >= BootBreakpoints.xl && width < BootBreakpoints.xxl;
  bool get onlyXxl => width >= BootBreakpoints.xxl;

  // Device convenience helpers
  bool get isMobile => width < BootBreakpoints.md;
  bool get isTablet =>
      width >= BootBreakpoints.md && width < BootBreakpoints.lg;
  bool get isDesktop => width >= BootBreakpoints.lg;

  String get currentTier {
    if (xxl) return 'xxl';
    if (xl) return 'xl';
    if (lg) return 'lg';
    if (md) return 'md';
    if (sm) return 'sm';
    return 'xs';
  }
}

extension BootThemeContextExtension on BuildContext {
  // Responsive Breakpoints
  BootScreen get screen => BootScreen(this);

  T responsive<T>({required T xs, T? sm, T? md, T? lg, T? xl, T? xxl}) {
    final w = MediaQuery.sizeOf(this).width;
    if (w >= BootBreakpoints.xxl && xxl != null) return xxl;
    if (w >= BootBreakpoints.xl && xl != null) return xl;
    if (w >= BootBreakpoints.lg && lg != null) return lg;
    if (w >= BootBreakpoints.md && md != null) return md;
    if (w >= BootBreakpoints.sm && sm != null) return sm;
    return xs;
  }

  // Theme & Colors
  ThemeData get theme => Theme.of(this);
  ColorScheme get colors => Theme.of(this).colorScheme;
  TextTheme get text => Theme.of(this).textTheme;
  AppBrandColors get brandColors =>
      Theme.of(this).extension<AppBrandColors>() ?? AppBrandColors.light();
  bool get isDarkMode => Theme.of(this).brightness == Brightness.dark;
}

// ============================================================================
// 5. SPACING UTILITIES & WIDGET EXTENSIONS (0-5 Scale: 0, 4, 8, 16, 24, 48)
// ============================================================================

class BootSpace {
  BootSpace._();

  static const double s0 = 0.0;
  static const double s1 = 4.0;
  static const double s2 = 8.0;
  static const double s3 = 16.0;
  static const double s4 = 24.0;
  static const double s5 = 48.0;

  static double scale(int level) {
    switch (level) {
      case 0:
        return s0;
      case 1:
        return s1;
      case 2:
        return s2;
      case 3:
        return s3;
      case 4:
        return s4;
      case 5:
        return s5;
      default:
        return level * 8.0;
    }
  }

  // EdgeInsets presets
  static const EdgeInsets p0 = EdgeInsets.zero;
  static const EdgeInsets p1 = EdgeInsets.all(s1);
  static const EdgeInsets p2 = EdgeInsets.all(s2);
  static const EdgeInsets p3 = EdgeInsets.all(s3);
  static const EdgeInsets p4 = EdgeInsets.all(s4);
  static const EdgeInsets p5 = EdgeInsets.all(s5);

  static const EdgeInsets px2 = EdgeInsets.symmetric(horizontal: s2);
  static const EdgeInsets px3 = EdgeInsets.symmetric(horizontal: s3);
  static const EdgeInsets px4 = EdgeInsets.symmetric(horizontal: s4);

  static const EdgeInsets py2 = EdgeInsets.symmetric(vertical: s2);
  static const EdgeInsets py3 = EdgeInsets.symmetric(vertical: s3);
  static const EdgeInsets py4 = EdgeInsets.symmetric(vertical: s4);

  // Gap SizedBoxes
  static const SizedBox gap1 = SizedBox(width: s1, height: s1);
  static const SizedBox gap2 = SizedBox(width: s2, height: s2);
  static const SizedBox gap3 = SizedBox(width: s3, height: s3);
  static const SizedBox gap4 = SizedBox(width: s4, height: s4);
  static const SizedBox gap5 = SizedBox(width: s5, height: s5);
}

extension BootWidgetUtilities on Widget {
  Widget p(int level) =>
      Padding(padding: EdgeInsets.all(BootSpace.scale(level)), child: this);

  Widget px(int level) => Padding(
    padding: EdgeInsets.symmetric(horizontal: BootSpace.scale(level)),
    child: this,
  );

  Widget py(int level) => Padding(
    padding: EdgeInsets.symmetric(vertical: BootSpace.scale(level)),
    child: this,
  );

  Widget m({int t = 0, int b = 0, int s = 0, int e = 0}) => Container(
    margin: EdgeInsetsDirectional.only(
      top: BootSpace.scale(t),
      bottom: BootSpace.scale(b),
      start: BootSpace.scale(s),
      end: BootSpace.scale(e),
    ),
    child: this,
  );

  Widget get rounded =>
      ClipRRect(borderRadius: BorderRadius.circular(8), child: this);

  Widget get roundedPill =>
      ClipRRect(borderRadius: BorderRadius.circular(50), child: this);

  Widget get shadow => DecoratedBox(
    decoration: BoxDecoration(
      boxShadow: [
        BoxShadow(
          color: Colors.black.withValues(alpha: 0.10),
          blurRadius: 12,
          offset: const Offset(0, 4),
        ),
      ],
    ),
    child: this,
  );

  Widget dNone(bool hide) => hide ? const SizedBox.shrink() : this;
}

// ============================================================================
// 6. RESPONSIVE 12-COLUMN GRID SYSTEM (BootContainer, BootRow, BootCol)
// ============================================================================

class BootContainer extends StatelessWidget {
  final Widget child;
  final bool fluid;
  final EdgeInsetsGeometry? padding;
  final Color? color;

  const BootContainer({
    super.key,
    required this.child,
    this.fluid = false,
    this.padding,
    this.color,
  });

  const BootContainer.fluid({
    super.key,
    required this.child,
    this.padding,
    this.color,
  }) : fluid = true;

  double _getMaxWidth(double screenWidth) {
    if (fluid) return double.infinity;
    if (screenWidth >= BootBreakpoints.xxl) return 1320;
    if (screenWidth >= BootBreakpoints.xl) return 1140;
    if (screenWidth >= BootBreakpoints.lg) return 960;
    if (screenWidth >= BootBreakpoints.md) return 720;
    if (screenWidth >= BootBreakpoints.sm) return 540;
    return double.infinity;
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    return Container(
      width: double.infinity,
      color: color,
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: _getMaxWidth(width)),
        child: Padding(
          padding: padding ?? const EdgeInsets.symmetric(horizontal: 16),
          child: child,
        ),
      ),
    );
  }
}

class BootCol extends StatelessWidget {
  final Widget child;
  final int xs;
  final int? sm;
  final int? md;
  final int? lg;
  final int? xl;
  final int? xxl;

  const BootCol({
    super.key,
    required this.child,
    this.xs = 12,
    this.sm,
    this.md,
    this.lg,
    this.xl,
    this.xxl,
  }) : assert(xs >= 1 && xs <= 12, 'Column span must be between 1 and 12');

  int resolveSpan(BuildContext context) {
    return context
        .responsive<int>(xs: xs, sm: sm, md: md, lg: lg, xl: xl, xxl: xxl)
        .clamp(1, 12);
  }

  @override
  Widget build(BuildContext context) => child;
}

class BootRow extends StatelessWidget {
  final List<BootCol> children;
  final double gutter;
  final WrapAlignment alignment;
  final WrapCrossAlignment crossAlignment;

  const BootRow({
    super.key,
    required this.children,
    this.gutter = 16.0,
    this.alignment = WrapAlignment.start,
    this.crossAlignment = WrapCrossAlignment.start,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final totalWidth = constraints.maxWidth;
        return Wrap(
          spacing: gutter,
          runSpacing: gutter,
          alignment: alignment,
          crossAxisAlignment: crossAlignment,
          children: children.map((col) {
            final span = col.resolveSpan(context);
            final fraction = span / 12.0;
            final columnsPerRow = (12 / span).floor();
            final totalGutter = columnsPerRow > 1
                ? gutter * (columnsPerRow - 1)
                : 0.0;
            final colWidth = ((totalWidth - totalGutter) * fraction).clamp(
              0.0,
              totalWidth,
            );

            return SizedBox(width: colWidth, child: col);
          }).toList(),
        );
      },
    );
  }
}

// ============================================================================
// 7. TYPOGRAPHY (BootText & String Extensions `.h1`, `.lead`, `.textMuted`)
// ============================================================================

class BootText {
  BootText._();

  static Text h1(String text, {Color? color, TextAlign? align}) => Text(
    text,
    textAlign: align,
    style: TextStyle(
      fontSize: 36,
      fontWeight: FontWeight.w700,
      height: 1.2,
      color: color,
    ),
  );

  static Text h2(String text, {Color? color, TextAlign? align}) => Text(
    text,
    textAlign: align,
    style: TextStyle(
      fontSize: 30,
      fontWeight: FontWeight.w700,
      height: 1.25,
      color: color,
    ),
  );

  static Text h3(String text, {Color? color, TextAlign? align}) => Text(
    text,
    textAlign: align,
    style: TextStyle(
      fontSize: 26,
      fontWeight: FontWeight.w600,
      height: 1.3,
      color: color,
    ),
  );

  static Text h4(String text, {Color? color, TextAlign? align}) => Text(
    text,
    textAlign: align,
    style: TextStyle(
      fontSize: 22,
      fontWeight: FontWeight.w600,
      height: 1.3,
      color: color,
    ),
  );

  static Text h5(String text, {Color? color, TextAlign? align}) => Text(
    text,
    textAlign: align,
    style: TextStyle(
      fontSize: 18,
      fontWeight: FontWeight.w600,
      height: 1.35,
      color: color,
    ),
  );

  static Text h6(String text, {Color? color, TextAlign? align}) => Text(
    text,
    textAlign: align,
    style: TextStyle(
      fontSize: 16,
      fontWeight: FontWeight.w600,
      height: 1.4,
      color: color,
    ),
  );

  static Text lead(String text, {Color? color, TextAlign? align}) => Text(
    text,
    textAlign: align,
    style: TextStyle(
      fontSize: 19,
      fontWeight: FontWeight.w300,
      height: 1.5,
      color: color,
    ),
  );

  static Text muted(String text, {double fontSize = 14, TextAlign? align}) =>
      Text(
        text,
        textAlign: align,
        style: TextStyle(fontSize: fontSize, color: BootColors.gray600),
      );
}

extension BootStringTypography on String {
  Text get h1 => BootText.h1(this);
  Text get h2 => BootText.h2(this);
  Text get h3 => BootText.h3(this);
  Text get h4 => BootText.h4(this);
  Text get h5 => BootText.h5(this);
  Text get h6 => BootText.h6(this);
  Text get lead => BootText.lead(this);
  Text get textMuted => BootText.muted(this);
}

// ============================================================================
// 8. BUTTONS (`BootButton` with `.sm`, `.lg`, `.outline`, `.block`, `.pill`)
// ============================================================================

class BootButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final BootVariant variant;
  final BootSize size;
  final bool isOutline;
  final bool isBlock;
  final bool isPill;
  final bool isLoading;
  final IconData? icon;

  const BootButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.variant = BootVariant.primary,
    this.size = BootSize.md,
    this.isOutline = false,
    this.isBlock = false,
    this.isPill = false,
    this.isLoading = false,
    this.icon,
  });

  const BootButton.primary(
    this.label, {
    super.key,
    required this.onPressed,
    this.size = BootSize.md,
    this.isOutline = false,
    this.isBlock = false,
    this.isPill = false,
    this.isLoading = false,
    this.icon,
  }) : variant = BootVariant.primary;

  const BootButton.secondary(
    this.label, {
    super.key,
    required this.onPressed,
    this.size = BootSize.md,
    this.isOutline = false,
    this.isBlock = false,
    this.isPill = false,
    this.isLoading = false,
    this.icon,
  }) : variant = BootVariant.secondary;

  const BootButton.success(
    this.label, {
    super.key,
    required this.onPressed,
    this.size = BootSize.md,
    this.isOutline = false,
    this.isBlock = false,
    this.isPill = false,
    this.isLoading = false,
    this.icon,
  }) : variant = BootVariant.success;

  const BootButton.danger(
    this.label, {
    super.key,
    required this.onPressed,
    this.size = BootSize.md,
    this.isOutline = false,
    this.isBlock = false,
    this.isPill = false,
    this.isLoading = false,
    this.icon,
  }) : variant = BootVariant.danger;

  const BootButton.warning(
    this.label, {
    super.key,
    required this.onPressed,
    this.size = BootSize.md,
    this.isOutline = false,
    this.isBlock = false,
    this.isPill = false,
    this.isLoading = false,
    this.icon,
  }) : variant = BootVariant.warning;

  // Chainable Modifier Getters
  BootButton get sm => _copyWith(size: BootSize.sm);
  BootButton get md => _copyWith(size: BootSize.md);
  BootButton get lg => _copyWith(size: BootSize.lg);
  BootButton get outline => _copyWith(isOutline: true);
  BootButton get block => _copyWith(isBlock: true);
  BootButton get pill => _copyWith(isPill: true);

  BootButton _copyWith({
    BootSize? size,
    bool? isOutline,
    bool? isBlock,
    bool? isPill,
  }) {
    return BootButton(
      key: key,
      label: label,
      onPressed: onPressed,
      variant: variant,
      size: size ?? this.size,
      isOutline: isOutline ?? this.isOutline,
      isBlock: isBlock ?? this.isBlock,
      isPill: isPill ?? this.isPill,
      isLoading: isLoading,
      icon: icon,
    );
  }

  @override
  Widget build(BuildContext context) {
    final baseColor = variant.color(context);
    final fgColor = isOutline ? baseColor : variant.onColor(context);
    final bgColor = isOutline ? Colors.transparent : baseColor;

    final EdgeInsets padding;
    final double fontSize;
    final double radius;

    switch (size) {
      case BootSize.sm:
        padding = const EdgeInsets.symmetric(horizontal: 10, vertical: 6);
        fontSize = 13;
        radius = isPill ? 50 : 5;
        break;
      case BootSize.md:
        padding = const EdgeInsets.symmetric(horizontal: 15, vertical: 10);
        fontSize = 15;
        radius = isPill ? 50 : 7;
        break;
      case BootSize.lg:
        padding = const EdgeInsets.symmetric(horizontal: 20, vertical: 14);
        fontSize = 18;
        radius = isPill ? 50 : 9;
        break;
    }

    final content = Row(
      mainAxisSize: isBlock ? MainAxisSize.max : MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (isLoading) ...[
          SizedBox(
            width: fontSize,
            height: fontSize,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              valueColor: AlwaysStoppedAnimation<Color>(fgColor),
            ),
          ),
          const SizedBox(width: 8),
        ] else if (icon != null) ...[
          Icon(icon, size: fontSize + 2, color: fgColor),
          const SizedBox(width: 6),
        ],
        if (isBlock)
          Expanded(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: fontSize,
                fontWeight: FontWeight.w600,
                color: fgColor,
              ),
            ),
          )
        else
          Text(
            label,
            style: TextStyle(
              fontSize: fontSize,
              fontWeight: FontWeight.w600,
              color: fgColor,
            ),
          ),
      ],
    );

    final btn = ElevatedButton(
      onPressed: isLoading ? null : onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: bgColor,
        foregroundColor: fgColor,
        elevation: 0,
        shadowColor: Colors.transparent,
        padding: padding,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radius),
          side: BorderSide(color: baseColor, width: 1.2),
        ),
      ),
      child: content,
    );

    return isBlock ? SizedBox(width: double.infinity, child: btn) : btn;
  }
}

// ============================================================================
// 9. ALERTS, BADGES, CARDS & FORM INPUTS (Theme-Aware)
// ============================================================================

class BootAlert extends StatefulWidget {
  final String message;
  final String? title;
  final BootVariant variant;
  final bool dismissible;
  final IconData? icon;

  const BootAlert({
    super.key,
    required this.message,
    this.title,
    this.variant = BootVariant.primary,
    this.dismissible = false,
    this.icon,
  });

  factory BootAlert.success(
    String message, {
    String? title,
    bool dismissible = false,
  }) => BootAlert(
    message: message,
    title: title,
    variant: BootVariant.success,
    dismissible: dismissible,
    icon: Icons.check_circle_outline,
  );

  factory BootAlert.danger(
    String message, {
    String? title,
    bool dismissible = false,
  }) => BootAlert(
    message: message,
    title: title,
    variant: BootVariant.danger,
    dismissible: dismissible,
    icon: Icons.error_outline,
  );

  factory BootAlert.warning(
    String message, {
    String? title,
    bool dismissible = false,
  }) => BootAlert(
    message: message,
    title: title,
    variant: BootVariant.warning,
    dismissible: dismissible,
    icon: Icons.warning_amber_rounded,
  );

  factory BootAlert.info(
    String message, {
    String? title,
    bool dismissible = false,
  }) => BootAlert(
    message: message,
    title: title,
    variant: BootVariant.info,
    dismissible: dismissible,
    icon: Icons.info_outline,
  );

  @override
  State<BootAlert> createState() => _BootAlertState();
}

class _BootAlertState extends State<BootAlert> {
  bool _visible = true;

  @override
  Widget build(BuildContext context) {
    if (!_visible) return const SizedBox.shrink();

    final bg = widget.variant.subtleColor(context);
    final fg = widget.variant.subtleTextColor(context);
    final border = widget.variant.color(context).withValues(alpha: 0.35);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: border),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (widget.icon != null) ...[
            Icon(widget.icon, color: fg, size: 20),
            const SizedBox(width: 10),
          ],
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (widget.title != null)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 4),
                    child: Text(
                      widget.title!,
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 15,
                        color: fg,
                      ),
                    ),
                  ),
                Text(widget.message, style: TextStyle(fontSize: 14, color: fg)),
              ],
            ),
          ),
          if (widget.dismissible)
            InkWell(
              onTap: () => setState(() => _visible = false),
              child: Padding(
                padding: const EdgeInsets.only(left: 8),
                child: Icon(Icons.close, size: 18, color: fg),
              ),
            ),
        ],
      ),
    );
  }
}

class BootBadge extends StatelessWidget {
  final String text;
  final BootVariant variant;
  final bool pill;

  const BootBadge(
    this.text, {
    super.key,
    this.variant = BootVariant.primary,
    this.pill = false,
  });

  const BootBadge.pill(
    this.text, {
    super.key,
    this.variant = BootVariant.primary,
  }) : pill = true;

  @override
  Widget build(BuildContext context) {
    final bg = variant.color(context);
    final fg = variant.onColor(context);

    return Container(
      padding: EdgeInsets.symmetric(horizontal: pill ? 10 : 8, vertical: 4),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(pill ? 50 : 5),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: fg,
          fontSize: 12,
          fontWeight: FontWeight.w600,
          height: 1.0,
        ),
      ),
    );
  }
}

class BootCard extends StatelessWidget {
  final Widget? header;
  final Widget? image;
  final Widget body;
  final Widget? footer;
  final Color? borderColor;
  final double borderRadius;
  final bool shadow;

  const BootCard({
    super.key,
    this.header,
    this.image,
    required this.body,
    this.footer,
    this.borderColor,
    this.borderRadius = 8.0,
    this.shadow = false,
  });

  @override
  Widget build(BuildContext context) {
    final brand = context.brandColors;
    final effectiveBorder = borderColor ?? brand.cardBorder;

    return Container(
      decoration: BoxDecoration(
        color: brand.cardBg,
        borderRadius: BorderRadius.circular(borderRadius),
        border: Border.all(color: effectiveBorder),
        boxShadow: shadow
            ? [
                BoxShadow(
                  color: Colors.black.withValues(
                    alpha: context.isDarkMode ? 0.25 : 0.06,
                  ),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ]
            : null,
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          if (header != null)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: brand.subtleBg,
                border: Border(bottom: BorderSide(color: effectiveBorder)),
              ),
              child: header,
            ),
          ?image,
          Padding(padding: const EdgeInsets.all(16), child: body),
          if (footer != null)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              decoration: BoxDecoration(
                color: brand.subtleBg,
                border: Border(top: BorderSide(color: effectiveBorder)),
              ),
              child: footer,
            ),
        ],
      ),
    );
  }
}

class BootInput extends StatelessWidget {
  final String? label;
  final String? placeholder;
  final String? helperText;
  final String? errorText;
  final TextEditingController? controller;
  final bool obscureText;
  final BootSize size;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final ValueChanged<String>? onChanged;
  final TextInputType? keyboardType;

  const BootInput({
    super.key,
    this.label,
    this.placeholder,
    this.helperText,
    this.errorText,
    this.controller,
    this.obscureText = false,
    this.size = BootSize.md,
    this.prefixIcon,
    this.suffixIcon,
    this.onChanged,
    this.keyboardType,
  });

  @override
  Widget build(BuildContext context) {
    final EdgeInsets padding;
    switch (size) {
      case BootSize.sm:
        padding = const EdgeInsets.symmetric(horizontal: 10, vertical: 8);
        break;
      case BootSize.md:
        padding = const EdgeInsets.symmetric(horizontal: 12, vertical: 12);
        break;
      case BootSize.lg:
        padding = const EdgeInsets.symmetric(horizontal: 16, vertical: 16);
        break;
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (label != null) ...[
          Text(
            label!,
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 6),
        ],
        TextField(
          controller: controller,
          obscureText: obscureText,
          onChanged: onChanged,
          keyboardType: keyboardType,
          style: TextStyle(fontSize: size == BootSize.lg ? 17 : 15),
          decoration: InputDecoration(
            hintText: placeholder,
            helperText: helperText,
            errorText: errorText,
            prefixIcon: prefixIcon,
            suffixIcon: suffixIcon,
            contentPadding: padding,
          ),
        ),
      ],
    );
  }
}

// ============================================================================
// 10. PROGRESS BARS, SPINNERS & THEME-AWARE MODALS
// ============================================================================

class BootProgress extends StatelessWidget {
  final double value;
  final BootVariant variant;
  final double height;
  final bool showLabel;

  const BootProgress({
    super.key,
    required this.value,
    this.variant = BootVariant.primary,
    this.height = 16.0,
    this.showLabel = false,
  });

  @override
  Widget build(BuildContext context) {
    final clamped = value.clamp(0.0, 1.0);
    final percent = (clamped * 100).round();

    return Container(
      height: height,
      width: double.infinity,
      decoration: BoxDecoration(
        color: context.brandColors.subtleBg,
        borderRadius: BorderRadius.circular(6),
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          FractionallySizedBox(
            widthFactor: clamped,
            child: Container(
              color: variant.color(context),
              alignment: Alignment.center,
              child: showLabel && height >= 14
                  ? Text(
                      '$percent%',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: variant.onColor(context),
                      ),
                    )
                  : null,
            ),
          ),
        ],
      ),
    );
  }
}

class BootSpinner extends StatelessWidget {
  final BootVariant variant;
  final BootSize size;

  const BootSpinner({
    super.key,
    this.variant = BootVariant.primary,
    this.size = BootSize.md,
  });

  @override
  Widget build(BuildContext context) {
    final double dim = switch (size) {
      BootSize.sm => 16,
      BootSize.md => 28,
      BootSize.lg => 42,
    };

    return SizedBox(
      width: dim,
      height: dim,
      child: CircularProgressIndicator(
        strokeWidth: size == BootSize.sm ? 2.0 : 3.0,
        valueColor: AlwaysStoppedAnimation<Color>(variant.color(context)),
      ),
    );
  }
}

class BootModal {
  BootModal._();

  static Future<T?> show<T>({
    required BuildContext context,
    required String title,
    required Widget body,
    List<Widget>? actions,
    bool dismissible = true,
  }) {
    return showDialog<T>(
      context: context,
      barrierDismissible: dismissible,
      builder: (ctx) => Dialog(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 500),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 16, 12, 12),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        title,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    if (dismissible)
                      IconButton(
                        icon: const Icon(Icons.close, size: 20),
                        onPressed: () => Navigator.of(ctx).pop(),
                      ),
                  ],
                ),
              ),
              const Divider(),
              Padding(padding: const EdgeInsets.all(20), child: body),
              if (actions != null && actions.isNotEmpty) ...[
                const Divider(),
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 12,
                  ),
                  child: Wrap(
                    alignment: WrapAlignment.end,
                    spacing: 8,
                    children: actions,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

//responsive_helper


enum ScreenSize { small, medium, large }

enum AppPlatform { web, android, ios, windows, macos, linux, fuchsia }

class Breakpoints {
  Breakpoints._();

  static const double small = 800;
  static const double medium = 1100;
}

class ResponsiveHelper {
  const ResponsiveHelper(this.context);

  final BuildContext context;

  Size get size => MediaQuery.sizeOf(context);
  double get width => size.width;
  double get height => size.height;
  bool get isPortrait => height >= width;
  bool get isLandscape => width > height;
  bool get isWeb => kIsWeb;

  ScreenSize get screenSize {
    if (width < Breakpoints.small) return ScreenSize.small;
    if (width < Breakpoints.medium) return ScreenSize.medium;
    return ScreenSize.large;
  }

  bool get isSmall => screenSize == ScreenSize.small;
  bool get isMedium => screenSize == ScreenSize.medium;
  bool get isLarge => screenSize == ScreenSize.large;

  AppPlatform get platform {
    if (kIsWeb) return AppPlatform.web;
    return switch (defaultTargetPlatform) {
      TargetPlatform.android => AppPlatform.android,
      TargetPlatform.iOS => AppPlatform.ios,
      TargetPlatform.windows => AppPlatform.windows,
      TargetPlatform.macOS => AppPlatform.macos,
      TargetPlatform.linux => AppPlatform.linux,
      TargetPlatform.fuchsia => AppPlatform.fuchsia,
    };
  }

  bool get isMobilePlatform =>
      !kIsWeb &&
      (defaultTargetPlatform == TargetPlatform.android ||
          defaultTargetPlatform == TargetPlatform.iOS);

  bool get isDesktopPlatform =>
      !kIsWeb &&
      (defaultTargetPlatform == TargetPlatform.windows ||
          defaultTargetPlatform == TargetPlatform.macOS ||
          defaultTargetPlatform == TargetPlatform.linux);

  int get gridColumns => isSmall
      ? 1
      : isMedium
      ? 2
      : 3;
  double get pagePadding => isSmall
      ? 16
      : isMedium
      ? 24
      : 32;
  double get maxContentWidth => 1200;

  T value<T>({required T small, T? medium, required T large}) {
    if (isLarge) return large;
    if (isMedium) return medium ?? small;
    return small;
  }
}
