import 'package:flutter/material.dart';
import '../app/theme.dart';

/// Reusable tone lookup — matches the tone IDs used in data.dart.
List<Color> toneFor(String id) {
  switch (id) {
    case 'green':  return LarderColors.toneGreen;
    case 'yellow': return LarderColors.toneYellow;
    case 'plum':   return LarderColors.tonePlum;
    case 'slate':  return LarderColors.toneSlate;
    case 'brown':  return LarderColors.toneBrown;
    default:       return LarderColors.toneOrange;
  }
}

/// Small pill badge used for tags, promos, filters.
class Pill extends StatelessWidget {
  final String text;
  final Color? bg;
  final Color? fg;
  final IconData? icon;
  final EdgeInsets padding;
  final double fontSize;

  const Pill(
    this.text, {
    super.key,
    this.bg,
    this.fg,
    this.icon,
    this.padding = const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
    this.fontSize = 11,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: bg ?? LarderColors.accentSoft,
        borderRadius: BorderRadius.circular(LarderRadius.pill),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: fontSize + 2, color: fg ?? LarderColors.accent),
            const SizedBox(width: 4),
          ],
          Text(
            text,
            style: TextStyle(
              fontSize: fontSize,
              fontWeight: FontWeight.w600,
              color: fg ?? LarderColors.accent,
              letterSpacing: 0.5,
            ),
          ),
        ],
      ),
    );
  }
}

/// Circular icon button (e.g. back arrow on hero image).
class RoundIconButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback? onPressed;
  final Color? bg;
  final Color? fg;
  final double size;
  const RoundIconButton({
    super.key,
    required this.icon,
    this.onPressed,
    this.bg,
    this.fg,
    this.size = 40,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: bg ?? Colors.white,
      shape: const CircleBorder(),
      child: InkWell(
        onTap: onPressed,
        customBorder: const CircleBorder(),
        child: SizedBox(
          width: size,
          height: size,
          child: Icon(icon, size: 20, color: fg ?? LarderColors.ink),
        ),
      ),
    );
  }
}

/// Standard card container used for list items, summary panels, etc.
class LCard extends StatelessWidget {
  final Widget child;
  final EdgeInsets padding;
  final BorderRadius? radius;
  const LCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(14),
    this.radius,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: LarderColors.bgCard,
        borderRadius: radius ?? BorderRadius.circular(LarderRadius.lg),
      ),
      child: child,
    );
  }
}
