import 'package:flutter/material.dart';

/// Food imagery placeholder.
/// TODO: replace with CachedNetworkImage or AssetImage when real dish photos exist.
class DishPlaceholder extends StatelessWidget {
  final String? label;
  final List<Color> tone; // [stripeA, stripeB, bg]
  final double? width;
  final double? height;
  final BorderRadius? radius;
  final List<Widget> children;

  const DishPlaceholder({
    super.key,
    this.label,
    required this.tone,
    this.width,
    this.height,
    this.radius,
    this.children = const [],
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: radius ?? BorderRadius.circular(0),
      child: Container(
        width: width,
        height: height,
        color: tone[2],
        child: Stack(
          fit: StackFit.expand,
          children: [
            CustomPaint(painter: _StripesPainter(tone[0], tone[1])),
            if (label != null)
              Center(
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
                  decoration: BoxDecoration(
                    color: const Color(0xD8FFF8F0),
                    borderRadius: BorderRadius.circular(3),
                  ),
                  child: Text(
                    label!.toUpperCase(),
                    style: const TextStyle(
                      fontFamily: 'monospace',
                      fontSize: 9,
                      color: Color(0xFF8A4A2A),
                      letterSpacing: 0.6,
                    ),
                  ),
                ),
              ),
            ...children,
          ],
        ),
      ),
    );
  }
}

class _StripesPainter extends CustomPainter {
  final Color a;
  final Color b;
  _StripesPainter(this.a, this.b);

  @override
  void paint(Canvas canvas, Size size) {
    const stripe = 16.0;
    final diag = size.width + size.height;
    for (double x = -diag; x < diag; x += stripe) {
      final paintA = Paint()..color = a;
      final paintB = Paint()..color = b;
      final p1 = Offset(x, 0);
      final p2 = Offset(x + size.height, size.height);
      canvas.drawLine(p1, p2, paintA..strokeWidth = 8);
      final p3 = Offset(x + 8, 0);
      final p4 = Offset(x + 8 + size.height, size.height);
      canvas.drawLine(p3, p4, paintB..strokeWidth = 8);
    }
  }

  @override
  bool shouldRepaint(_) => false;
}
