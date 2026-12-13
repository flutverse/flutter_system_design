// Bootstrap-inspired Flutter UI utilities and components.
// Requires theme.dart in the same directory.
import 'package:flutter/material.dart';
import 'theme.dart';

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
