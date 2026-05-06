import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../app/theme.dart';
import '../data.dart';
import '../state/cart.dart';
import '../widgets/dish_placeholder.dart';
import '../widgets/ui.dart';

class RestaurantScreen extends ConsumerStatefulWidget {
  final String id;
  const RestaurantScreen({super.key, required this.id});
  @override
  ConsumerState<RestaurantScreen> createState() => _RestaurantScreenState();
}

class _RestaurantScreenState extends ConsumerState<RestaurantScreen> {
  String _section = 'popular';
  static const _sections = ['popular', 'mains', 'sides', 'drinks'];

  @override
  Widget build(BuildContext context) {
    final r = restaurants.firstWhere((x) => x.id == widget.id, orElse: () => restaurants[0]);
    final menu = dishes['olive']!;
    return Scaffold(
      backgroundColor: LarderColors.bg,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            pinned: false,
            expandedHeight: 240,
            backgroundColor: LarderColors.bg,
            automaticallyImplyLeading: false,
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(children: [
                DishPlaceholder(
                  label: 'restaurant interior',
                  tone: toneFor(r.tone),
                  width: double.infinity,
                  height: 240,
                ),
                Positioned(
                  top: 50, left: 16,
                  child: RoundIconButton(icon: Icons.chevron_left, onPressed: () => context.go('/home')),
                ),
                const Positioned(
                  top: 50, right: 16,
                  child: RoundIconButton(icon: Icons.favorite_border),
                ),
              ]),
            ),
          ),
          SliverToBoxAdapter(
            child: Transform.translate(
              offset: const Offset(0, -28),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: LCard(
                  padding: const EdgeInsets.all(18),
                  radius: BorderRadius.circular(LarderRadius.xl),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(r.cuisine.toUpperCase(), style: LarderTheme.label(color: LarderColors.accent)),
                      const SizedBox(height: 4),
                      Text(r.name, style: LarderTheme.serif(30)),
                      const SizedBox(height: 10),
                      Row(children: [
                        const Icon(Icons.star, size: 14, color: LarderColors.accent),
                        const SizedBox(width: 4),
                        Text('${r.rating}', style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
                        Text('  (${r.reviews})  ·  ${r.distance}  ·  ${r.priceLevel}',
                            style: const TextStyle(fontSize: 13, color: LarderColors.inkSoft)),
                      ]),
                      const SizedBox(height: 12),
                      Row(children: [
                        _StatCell(label: 'Delivery', value: '${r.time} min'),
                        const SizedBox(width: 8),
                        _StatCell(label: 'Fee', value: r.fee),
                        const SizedBox(width: 8),
                        const _StatCell(label: 'Min', value: '\$12'),
                      ]),
                    ],
                  ),
                ),
              ),
            ),
          ),
          SliverPersistentHeader(
            pinned: true,
            delegate: _SectionTabsHeader(
              current: _section,
              sections: _sections,
              onTap: (s) => setState(() => _section = s),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 4, 20, 40),
            sliver: SliverList.separated(
              itemCount: menu.length,
              separatorBuilder: (_, __) => const Divider(color: LarderColors.line, height: 1),
              itemBuilder: (_, i) {
                final d = menu[i];
                return InkWell(
                  onTap: () => context.push('/dish/${r.id}/${d.id}'),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              if (d.popular) ...[
                                const Pill('POPULAR', icon: Icons.local_fire_department, fontSize: 10),
                                const SizedBox(height: 6),
                              ],
                              Text(d.name, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600)),
                              const SizedBox(height: 3),
                              Text(d.desc, maxLines: 2, overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(fontSize: 12, color: LarderColors.inkSoft, height: 1.4)),
                              const SizedBox(height: 8),
                              Text('\$${d.price.toStringAsFixed(2)}',
                                  style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
                            ],
                          ),
                        ),
                        const SizedBox(width: 14),
                        Stack(clipBehavior: Clip.none, children: [
                          DishPlaceholder(tone: toneFor(d.tone), width: 92, height: 92, radius: BorderRadius.circular(12)),
                          Positioned(
                            bottom: -10, right: -6,
                            child: Material(
                              color: Colors.white,
                              shape: const CircleBorder(side: BorderSide(color: LarderColors.line)),
                              elevation: 1,
                              child: InkWell(
                                customBorder: const CircleBorder(),
                                onTap: () {
                                  ref.read(cartProvider.notifier).add(CartItem(
                                    id: d.id, name: d.name, price: d.price, qty: 1,
                                    restaurantId: r.id, restaurantName: r.name, tone: d.tone,
                                  ));
                                },
                                child: const SizedBox(width: 32, height: 32, child: Icon(Icons.add, size: 16)),
                              ),
                            ),
                          ),
                        ]),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _StatCell extends StatelessWidget {
  final String label, value;
  const _StatCell({required this.label, required this.value});
  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(color: LarderColors.bg, borderRadius: BorderRadius.circular(10)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: const TextStyle(fontSize: 11, color: LarderColors.inkSoft)),
            Text(value, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
          ],
        ),
      ),
    );
  }
}

class _SectionTabsHeader extends SliverPersistentHeaderDelegate {
  final String current;
  final List<String> sections;
  final ValueChanged<String> onTap;
  _SectionTabsHeader({required this.current, required this.sections, required this.onTap});
  @override double get minExtent => 48;
  @override double get maxExtent => 48;
  @override bool shouldRebuild(covariant _SectionTabsHeader old) => old.current != current;
  @override
  Widget build(context, offset, overlaps) {
    return Container(
      color: LarderColors.bg,
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(children: [
        for (final s in sections)
          Padding(
            padding: const EdgeInsets.only(right: 22),
            child: GestureDetector(
              onTap: () => onTap(s),
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  border: Border(bottom: BorderSide(
                    color: current == s ? LarderColors.accent : Colors.transparent, width: 2)),
                ),
                child: Text(
                  '${s[0].toUpperCase()}${s.substring(1)}',
                  style: TextStyle(
                    fontSize: 13, fontWeight: FontWeight.w600,
                    color: current == s ? LarderColors.ink : LarderColors.inkMuted,
                  ),
                ),
              ),
            ),
          ),
      ]),
    );
  }
}
