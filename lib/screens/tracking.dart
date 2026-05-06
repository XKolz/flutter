import 'dart:async';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../app/theme.dart';
import '../widgets/ui.dart';

class TrackingScreen extends StatefulWidget {
  const TrackingScreen({super.key});
  @override
  State<TrackingScreen> createState() => _TrackingScreenState();
}

class _TrackingScreenState extends State<TrackingScreen> {
  int _stage = 1;
  Timer? _t;

  @override
  void initState() {
    super.initState();
    _t = Timer.periodic(const Duration(seconds: 3), (_) {
      if (_stage < 3) setState(() => _stage++);
    });
  }

  @override
  void dispose() { _t?.cancel(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    const stages = [
      ['Order received', 'Sent to the kitchen'],
      ['Preparing', 'Being cooked with care'],
      ['On the way', 'Mateo is riding to you'],
      ['Delivered', 'Enjoy your meal'],
    ];
    return Scaffold(
      backgroundColor: LarderColors.bg,
      body: Column(children: [
        // Map placeholder
        Stack(children: [
          Container(
            height: 360, width: double.infinity,
            color: const Color(0xFFE5EFE0),
            child: CustomPaint(painter: _MapPainter()),
          ),
          Positioned(
            top: 50, left: 16,
            child: RoundIconButton(icon: Icons.chevron_left, onPressed: () => context.go('/home')),
          ),
          Positioned(
            top: 50, right: 16,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(LarderRadius.pill), boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 8)]),
              child: Row(mainAxisSize: MainAxisSize.min, children: const [
                CircleAvatar(radius: 3, backgroundColor: LarderColors.accent),
                SizedBox(width: 6),
                Text('18 min', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
              ]),
            ),
          ),
        ]),
        Expanded(
          child: Transform.translate(
            offset: const Offset(0, -24),
            child: Container(
              padding: const EdgeInsets.all(20),
              decoration: const BoxDecoration(color: LarderColors.bg),
              child: ListView(
                padding: EdgeInsets.zero,
                children: [
                  LCard(
                    padding: const EdgeInsets.all(20),
                    radius: BorderRadius.circular(LarderRadius.xl),
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text(stages[_stage][0].toUpperCase(),
                          style: LarderTheme.label(color: LarderColors.accent)),
                      const SizedBox(height: 6),
                      Text('Arriving 4:28 PM', style: LarderTheme.serif(28)),
                      const SizedBox(height: 4),
                      Text(stages[_stage][1], style: const TextStyle(fontSize: 14, color: LarderColors.inkSoft)),
                      const SizedBox(height: 20),
                      Row(children: [
                        for (int i = 0; i < 4; i++) ...[
                          Expanded(child: AnimatedContainer(
                            duration: const Duration(milliseconds: 400),
                            height: 4,
                            decoration: BoxDecoration(
                              color: i <= _stage ? LarderColors.accent : LarderColors.line,
                              borderRadius: BorderRadius.circular(2),
                            ),
                          )),
                          if (i < 3) const SizedBox(width: 4),
                        ],
                      ]),
                      const SizedBox(height: 20),
                      const Divider(color: LarderColors.line),
                      const SizedBox(height: 10),
                      Row(children: [
                        Container(
                          width: 48, height: 48,
                          decoration: const BoxDecoration(color: LarderColors.ink, shape: BoxShape.circle),
                          alignment: Alignment.center,
                          child: const Text('M', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w700)),
                        ),
                        const SizedBox(width: 14),
                        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: const [
                          Text('Mateo R.', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
                          Text('E-bike · ★ 4.9', style: TextStyle(fontSize: 12, color: LarderColors.inkSoft)),
                        ])),
                        Container(
                          width: 40, height: 40,
                          decoration: const BoxDecoration(color: LarderColors.bg, shape: BoxShape.circle),
                          child: const Icon(Icons.phone, size: 18),
                        ),
                      ]),
                    ]),
                  ),
                ],
              ),
            ),
          ),
        ),
      ]),
    );
  }
}

class _MapPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final road = Paint()..color = Colors.white.withOpacity(0.6)..strokeWidth = 4;
    final road2 = Paint()..color = Colors.white.withOpacity(0.3)..strokeWidth = 1.5;
    for (double x = 0; x < size.width; x += 80) canvas.drawLine(Offset(x, 0), Offset(x, size.height), road);
    for (double y = 0; y < size.height; y += 80) canvas.drawLine(Offset(0, y), Offset(size.width, y), road);
    for (double x = 20; x < size.width; x += 40) canvas.drawLine(Offset(x, 0), Offset(x, size.height), road2);
    for (double y = 20; y < size.height; y += 40) canvas.drawLine(Offset(0, y), Offset(size.width, y), road2);
    final route = Paint()..color = LarderColors.accent..strokeWidth = 3..style = PaintingStyle.stroke;
    final path = Path()..moveTo(60, 320)..quadraticBezierTo(150, 240, 220, 180)..quadraticBezierTo(290, 120, 340, 60);
    canvas.drawPath(path, route);
    // courier dot
    canvas.drawCircle(const Offset(218, 180), 10, Paint()..color = Colors.white);
    canvas.drawCircle(const Offset(218, 180), 8, Paint()..color = LarderColors.accent);
  }
  @override bool shouldRepaint(_) => false;
}
