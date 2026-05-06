import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../app/theme.dart';
import '../data.dart';
import '../widgets/dish_placeholder.dart';
import '../widgets/ui.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _cat = 'All';

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          // Header
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 14, 20, 8),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('DELIVER TO', style: LarderTheme.label(size: 11, color: LarderColors.inkMuted)),
                      const SizedBox(height: 2),
                      Row(children: const [
                        Icon(Icons.location_on, size: 16, color: LarderColors.accent),
                        SizedBox(width: 4),
                        Text('214 Larkin St', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600)),
                        Icon(Icons.chevron_right, size: 16, color: LarderColors.inkMuted),
                      ]),
                    ],
                  ),
                ),
                Container(
                  width: 40, height: 40,
                  decoration: const BoxDecoration(color: LarderColors.accentSoft, shape: BoxShape.circle),
                  alignment: Alignment.center,
                  child: const Text('MA', style: TextStyle(color: LarderColors.accent, fontSize: 14, fontWeight: FontWeight.w700)),
                ),
              ],
            ),
          ),
          // Search bar
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: InkWell(
              onTap: () => context.go('/search'),
              borderRadius: BorderRadius.circular(LarderRadius.md),
              child: Container(
                height: 48,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(color: LarderColors.line),
                  borderRadius: BorderRadius.circular(LarderRadius.md),
                ),
                child: Row(children: const [
                  Icon(Icons.search, color: LarderColors.inkMuted),
                  SizedBox(width: 10),
                  Expanded(child: Text('Search restaurants or dishes', style: TextStyle(color: LarderColors.inkMuted, fontSize: 14))),
                  Icon(Icons.tune, color: LarderColors.inkMuted, size: 18),
                ]),
              ),
            ),
          ),
          // AI hero
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
            child: InkWell(
              onTap: () => context.push('/ai'),
              borderRadius: BorderRadius.circular(LarderRadius.xl),
              child: Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [LarderColors.ink, Color(0xFF2A211A)],
                    begin: Alignment.topLeft, end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(LarderRadius.xl),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(children: [
                      const Icon(Icons.auto_awesome, size: 14, color: LarderColors.accent),
                      const SizedBox(width: 6),
                      Text('PICKED FOR YOU',
                          style: TextStyle(color: Colors.white.withOpacity(0.7), fontSize: 11, fontWeight: FontWeight.w700, letterSpacing: 0.8)),
                    ]),
                    const SizedBox(height: 8),
                    Text('A lighter Thursday.', style: LarderTheme.serif(32, color: Colors.white)),
                    const SizedBox(height: 6),
                    Text('Based on your week — 3 AI picks under 600 kcal, ready fast.',
                        style: TextStyle(color: Colors.white.withOpacity(0.75), fontSize: 13, height: 1.5)),
                    const SizedBox(height: 16),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                      decoration: BoxDecoration(color: LarderColors.accent, borderRadius: BorderRadius.circular(LarderRadius.pill)),
                      child: const Text('See picks  →', style: TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.w600)),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 22),
          // Categories
          SizedBox(
            height: 36,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              itemCount: categories.length,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (_, i) {
                final c = categories[i];
                final active = _cat == c;
                return GestureDetector(
                  onTap: () => setState(() => _cat = c),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                    decoration: BoxDecoration(
                      color: active ? LarderColors.ink : Colors.white,
                      border: Border.all(color: active ? Colors.transparent : LarderColors.line),
                      borderRadius: BorderRadius.circular(LarderRadius.pill),
                    ),
                    child: Text(c, style: TextStyle(color: active ? Colors.white : LarderColors.ink, fontSize: 13, fontWeight: FontWeight.w500)),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 18),
          // Popular
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
            child: Row(children: [
              Text('Popular near you', style: LarderTheme.serif(24)),
              const Spacer(),
              const Text('See all', style: TextStyle(fontSize: 12, color: LarderColors.inkSoft)),
            ]),
          ),
          SizedBox(
            height: 200,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              itemCount: 4,
              separatorBuilder: (_, __) => const SizedBox(width: 12),
              itemBuilder: (_, i) {
                final r = restaurants[i];
                return GestureDetector(
                  onTap: () => context.push('/restaurant/${r.id}'),
                  child: SizedBox(
                    width: 200,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        DishPlaceholder(
                          label: r.name.toLowerCase(),
                          tone: toneFor(r.tone),
                          height: 130, width: 200,
                          radius: BorderRadius.circular(14),
                        ),
                        const SizedBox(height: 10),
                        Text(r.name, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
                        const SizedBox(height: 3),
                        Row(children: [
                          const Icon(Icons.star, size: 12, color: LarderColors.accent),
                          const SizedBox(width: 3),
                          Text('${r.rating}', style: const TextStyle(fontSize: 12, color: LarderColors.inkSoft)),
                          const Text('  ·  ', style: TextStyle(fontSize: 12, color: LarderColors.inkSoft)),
                          Text('${r.time} min', style: const TextStyle(fontSize: 12, color: LarderColors.inkSoft)),
                        ]),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 24),
          // All restaurants list
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
            child: Text('All restaurants', style: LarderTheme.serif(24)),
          ),
          ...restaurants.map((r) => Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
            child: InkWell(
              onTap: () => context.push('/restaurant/${r.id}'),
              child: Row(children: [
                DishPlaceholder(
                  tone: toneFor(r.tone), width: 84, height: 84,
                  radius: BorderRadius.circular(12),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(r.name, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600)),
                      const SizedBox(height: 2),
                      Text('${r.cuisine} · ${r.priceLevel}', style: const TextStyle(fontSize: 12, color: LarderColors.inkSoft)),
                      const SizedBox(height: 6),
                      Text('★ ${r.rating}  ·  ${r.time} min  ·  ${r.fee} fee',
                          style: const TextStyle(fontSize: 12, color: LarderColors.inkSoft)),
                    ],
                  ),
                ),
              ]),
            ),
          )),
          const SizedBox(height: 40),
        ],
      ),
    );
  }
}
