import 'package:flutter/material.dart';


/// Bootstrap-inspired width breakpoints, in logical pixels.
class BootBreakpoints {
  BootBreakpoints._();

  static const double xs = 0;
  static const double sm = 576;
  static const double md = 768;
  static const double lg = 992;
  static const double xl = 1200;
  static const double xxl = 1400;
}

enum BootOrientation { portrait, landscape }

enum BootScreenClass { mobile, tablet, desktop }

/// Read responsive information from the current widget's available viewport.
///
/// Uses MediaQuery, so values reflect the app window, not the physical device.
class BootScreen {
  const BootScreen(this.context);

  final BuildContext context;

  Size get size => MediaQuery.sizeOf(context);
  double get width => size.width;
  double get height => size.height;

  BootOrientation get orientation =>
      width >= height ? BootOrientation.landscape : BootOrientation.portrait;

  bool get isPortrait => orientation == BootOrientation.portrait;
  bool get isLandscape => orientation == BootOrientation.landscape;

  /// Width-based category. This is intentionally independent of OS/platform.
  BootScreenClass get screenClass {
    if (width < BootBreakpoints.md) return BootScreenClass.mobile;
    if (width < BootBreakpoints.lg) return BootScreenClass.tablet;
    return BootScreenClass.desktop;
  }

  bool get isMobile => screenClass == BootScreenClass.mobile;
  bool get isTablet => screenClass == BootScreenClass.tablet;
  bool get isDesktop => screenClass == BootScreenClass.desktop;

  // Minimum-width breakpoint checks.
  bool get xs => width < BootBreakpoints.sm;
  bool get sm => width >= BootBreakpoints.sm;
  bool get md => width >= BootBreakpoints.md;
  bool get lg => width >= BootBreakpoints.lg;
  bool get xl => width >= BootBreakpoints.xl;
  bool get xxl => width >= BootBreakpoints.xxl;

  // Exact breakpoint-tier checks.
  bool get onlyXs => width < BootBreakpoints.sm;
  bool get onlySm => width >= BootBreakpoints.sm && width < BootBreakpoints.md;
  bool get onlyMd => width >= BootBreakpoints.md && width < BootBreakpoints.lg;
  bool get onlyLg => width >= BootBreakpoints.lg && width < BootBreakpoints.xl;
  bool get onlyXl => width >= BootBreakpoints.xl && width < BootBreakpoints.xxl;
  bool get onlyXxl => width >= BootBreakpoints.xxl;

  String get currentTier {
    if (xxl) return 'xxl';
    if (xl) return 'xl';
    if (lg) return 'lg';
    if (md) return 'md';
    if (sm) return 'sm';
    return 'xs';
  }

  /// Common page gutters. Override these values in your own design if needed.
  double get pagePadding {
    if (width < BootBreakpoints.sm) return 16;
    if (width < BootBreakpoints.lg) return 24;
    return 32;
  }

  double get maxContentWidth => 1200;
}

extension BootResponsiveContextExtension on BuildContext {
  BootScreen get screen => BootScreen(this);

  /// Select a value for the largest matching breakpoint.
  /// Missing tiers fall back to the nearest smaller supplied value, then xs.
  T responsive<T>({required T xs, T? sm, T? md, T? lg, T? xl, T? xxl}) {
    final w = MediaQuery.sizeOf(this).width;
    if (w >= BootBreakpoints.xxl && xxl != null) return xxl;
    if (w >= BootBreakpoints.xl && xl != null) return xl;
    if (w >= BootBreakpoints.lg && lg != null) return lg;
    if (w >= BootBreakpoints.md && md != null) return md;
    if (w >= BootBreakpoints.sm && sm != null) return sm;
    return xs;
  }
}

/// Centered content container with Bootstrap-like maximum widths.
class BootContainer extends StatelessWidget {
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

  final Widget child;
  final bool fluid;
  final EdgeInsetsGeometry? padding;
  final Color? color;

  double _maxWidth(double width) {
    if (fluid) return double.infinity;
    if (width >= BootBreakpoints.xxl) return 1320;
    if (width >= BootBreakpoints.xl) return 1140;
    if (width >= BootBreakpoints.lg) return 960;
    if (width >= BootBreakpoints.md) return 720;
    if (width >= BootBreakpoints.sm) return 540;
    return double.infinity;
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    return ColoredBox(
      color: color ?? Colors.transparent,
      child: Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: _maxWidth(width)),
          child: Padding(
            padding: padding ?? const EdgeInsets.symmetric(horizontal: 16),
            child: child,
          ),
        ),
      ),
    );
  }
}

/// A responsive grid row. Each BootCol span is from 1 to 12.
class BootRow extends StatelessWidget {
  const BootRow({
    super.key,
    required this.children,
    this.gutter = 16,
    this.alignment = WrapAlignment.start,
    this.crossAlignment = WrapCrossAlignment.start,
  });

  final List<BootCol> children;
  final double gutter;
  final WrapAlignment alignment;
  final WrapCrossAlignment crossAlignment;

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
          children: children.map((column) {
            final span = column.resolveSpan(context);
            final columnsPerRow = (12 / span).floor().clamp(1, 12);
            final rowGutters = gutter * (columnsPerRow - 1);
            final columnWidth = ((totalWidth - rowGutters) * span / 12)
                .clamp(0.0, totalWidth)
                .toDouble();
            return SizedBox(width: columnWidth, child: column.child);
          }).toList(),
        );
      },
    );
  }
}

class BootCol extends StatelessWidget {
  const BootCol({
    super.key,
    required this.child,
    this.xs = 12,
    this.sm,
    this.md,
    this.lg,
    this.xl,
    this.xxl,
  }) : assert(xs >= 1 && xs <= 12);

  final Widget child;
  final int xs;
  final int? sm;
  final int? md;
  final int? lg;
  final int? xl;
  final int? xxl;

  int resolveSpan(BuildContext context) {
    return context
        .responsive<int>(xs: xs, sm: sm, md: md, lg: lg, xl: xl, xxl: xxl)
        .clamp(1, 12)
        .toInt();
  }

  @override
  Widget build(BuildContext context) => child;
}

/// Choose a page body by available width and orientation.
///
/// This is useful when one page needs different navigation/content structures
/// on narrow, medium, and wide windows. It does not detect the operating system.
class BootResponsiveLayout extends StatelessWidget {
  const BootResponsiveLayout({
    super.key,
    required this.mobile,
    required this.tablet,
    required this.desktop,
  });

  final WidgetBuilder mobile;
  final WidgetBuilder tablet;
  final WidgetBuilder desktop;

  @override
  Widget build(BuildContext context) {
    final screen = context.screen;
    if (screen.isDesktop) return desktop(context);
    if (screen.isTablet) return tablet(context);
    return mobile(context);
  }
}

/// A simple single-page scaffold that supplies responsive page padding and
/// a centered maximum-width content area.
class BootResponsivePage extends StatelessWidget {
  const BootResponsivePage({
    super.key,
    required this.child,
    this.appBar,
    this.maxContentWidth = 1200,
    this.backgroundColor,
    this.padding,
  });

  final Widget child;
  final PreferredSizeWidget? appBar;
  final double maxContentWidth;
  final Color? backgroundColor;
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    final screen = context.screen;
    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: appBar,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: padding ?? EdgeInsets.all(screen.pagePadding),
          child: Center(
            child: ConstrainedBox(
              constraints: BoxConstraints(
                maxWidth: maxContentWidth,
                minWidth: 0,
              ),
              child: SizedBox(width: double.infinity, child: child),
            ),
          ),
        ),
      ),
    );
  }
}
