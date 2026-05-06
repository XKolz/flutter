import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../app/theme.dart';
import '../widgets/ui.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  static const _sections = [
    ('Account', [
      ('Personal info', 'Maya A.'),
      ('Addresses', '3 saved'),
      ('Payment methods', '2 cards'),
    ]),
    ('Preferences', [
      ('Dietary preferences', 'Vegetarian'),
      ('Notifications', 'On'),
      ('Appearance', 'Light'),
    ]),
    ('Support', [
      ('Help center', ''),
      ('Terms & privacy', ''),
      ('Sign out', ''),
    ]),
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 14, 20, 40),
        children: [
          Row(children: [
            IconButton(icon: const Icon(Icons.chevron_left), onPressed: () => context.go('/home')),
            const SizedBox(width: 4),
            Text('Profile', style: LarderTheme.serif(28)),
          ]),
          const SizedBox(height: 12),
          Row(children: [
            Container(
              width: 64, height: 64,
              decoration: const BoxDecoration(color: LarderColors.accent, shape: BoxShape.circle),
              alignment: Alignment.center,
              child: const Text('MA', style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.w700)),
            ),
            const SizedBox(width: 16),
            Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('Maya Alvarez', style: LarderTheme.serif(24)),
              const SizedBox(height: 2),
              const Text('Larder since 2024 · 42 orders', style: TextStyle(fontSize: 13, color: LarderColors.inkSoft)),
            ]),
          ]),
          const SizedBox(height: 18),
          Row(children: const [
            _Stat(value: '\$842', label: 'Saved'),
            SizedBox(width: 10),
            _Stat(value: '4.9', label: 'Your rating'),
            SizedBox(width: 10),
            _Stat(value: 'Gold', label: 'Tier'),
          ]),
          const SizedBox(height: 18),
          for (final section in _sections) ...[
            Padding(
              padding: const EdgeInsets.fromLTRB(4, 8, 0, 8),
              child: Text(section.$1.toUpperCase(), style: LarderTheme.label(size: 11, color: LarderColors.inkMuted)),
            ),
            LCard(
              padding: EdgeInsets.zero,
              child: Column(children: [
                for (int i = 0; i < section.$2.length; i++)
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                    decoration: BoxDecoration(
                      border: Border(bottom: BorderSide(color: i < section.$2.length - 1 ? LarderColors.line : Colors.transparent)),
                    ),
                    child: Row(children: [
                      Expanded(child: Text(section.$2[i].$1, style: const TextStyle(fontSize: 14))),
                      if (section.$2[i].$2.isNotEmpty)
                        Text(section.$2[i].$2, style: const TextStyle(fontSize: 13, color: LarderColors.inkSoft)),
                      const Icon(Icons.chevron_right, size: 18, color: LarderColors.inkMuted),
                    ]),
                  ),
              ]),
            ),
            const SizedBox(height: 12),
          ],
        ],
      ),
    );
  }
}

class _Stat extends StatelessWidget {
  final String value, label;
  const _Stat({required this.value, required this.label});
  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: LCard(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(value, style: LarderTheme.serif(22)),
          const SizedBox(height: 2),
          Text(label.toUpperCase(), style: LarderTheme.label(size: 11, color: LarderColors.inkSoft)),
        ]),
      ),
    );
  }
}
