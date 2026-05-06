import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../app/theme.dart';
import '../data.dart';
import '../widgets/dish_placeholder.dart';
import '../widgets/ui.dart';

class OrdersScreen extends StatelessWidget {
  const OrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 14, 20, 40),
        children: [
          Row(children: [
            IconButton(icon: const Icon(Icons.chevron_left), onPressed: () => context.go('/home')),
            const SizedBox(width: 4),
            Text('Orders', style: LarderTheme.serif(28)),
          ]),
          const SizedBox(height: 12),
          // Active
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: LarderColors.ink, borderRadius: BorderRadius.circular(LarderRadius.lg)),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Row(children: [
                Container(width: 6, height: 6, decoration: const BoxDecoration(color: LarderColors.accent, shape: BoxShape.circle)),
                const SizedBox(width: 6),
                Text('IN PROGRESS',
                    style: LarderTheme.label(size: 11, color: Colors.white70)),
              ]),
              const SizedBox(height: 4),
              Text('Olive & Stone', style: LarderTheme.serif(22, color: Colors.white)),
              const SizedBox(height: 4),
              const Text('Arriving in 18 min · Mateo on the way',
                  style: TextStyle(fontSize: 13, color: Colors.white70)),
              const SizedBox(height: 14),
              ElevatedButton(
                onPressed: () => context.push('/tracking'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white, foregroundColor: LarderColors.ink,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(LarderRadius.pill)),
                ),
                child: const Text('Track order', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
              ),
            ]),
          ),
          const SizedBox(height: 24),
          Text('PAST ORDERS', style: LarderTheme.label(size: 12)),
          const SizedBox(height: 12),
          for (final o in orderHistory) ...[
            LCard(
              child: Row(children: [
                DishPlaceholder(tone: toneFor(o.tone), width: 62, height: 62, radius: BorderRadius.circular(10)),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                      Text(o.restaurant, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
                      Text('\$${o.total.toStringAsFixed(2)}', style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
                    ]),
                    const SizedBox(height: 2),
                    Text(o.items.join(' · '), maxLines: 1, overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontSize: 12, color: LarderColors.inkSoft)),
                    const SizedBox(height: 8),
                    Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                      Text('${o.date} · ${o.status}', style: const TextStyle(fontSize: 11, color: LarderColors.inkMuted)),
                      const Text('Reorder', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: LarderColors.accent)),
                    ]),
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
