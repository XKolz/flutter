import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../app/theme.dart';
import '../state/cart.dart';
import '../widgets/dish_placeholder.dart';
import '../widgets/ui.dart';

class CartScreen extends ConsumerWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cart = ref.watch(cartProvider);
    final notifier = ref.read(cartProvider.notifier);

    if (cart.isEmpty) {
      return SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(40),
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              Container(
                width: 80, height: 80,
                decoration: const BoxDecoration(color: LarderColors.accentSoft, shape: BoxShape.circle),
                child: const Icon(Icons.shopping_bag_outlined, color: LarderColors.accent, size: 36),
              ),
              const SizedBox(height: 20),
              Text('Your bag is empty', style: LarderTheme.serif(28), textAlign: TextAlign.center),
              const SizedBox(height: 6),
              const Text('Add a dish to get started.', style: TextStyle(color: LarderColors.inkSoft)),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: () => context.go('/home'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: LarderColors.ink, foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(LarderRadius.md)),
                ),
                child: const Text('Browse restaurants'),
              ),
            ]),
          ),
        ),
      );
    }

    final subtotal = notifier.subtotal;
    const delivery = 1.99;
    final service = subtotal * 0.08;
    const tip = 3.00;
    final total = subtotal + delivery + service + tip;

    return SafeArea(
      child: Column(children: [
        Expanded(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 14, 20, 20),
            children: [
              Row(children: [
                IconButton(icon: const Icon(Icons.chevron_left), onPressed: () => context.go('/home')),
                const SizedBox(width: 4),
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text('Your order', style: LarderTheme.serif(24)),
                  Text('from ${cart.first.restaurantName}', style: const TextStyle(fontSize: 12, color: LarderColors.inkSoft)),
                ]),
              ]),
              const SizedBox(height: 18),
              LCard(
                child: Row(children: [
                  Container(
                    width: 38, height: 38,
                    decoration: BoxDecoration(color: LarderColors.accentSoft, borderRadius: BorderRadius.circular(10)),
                    child: const Icon(Icons.location_on, color: LarderColors.accent, size: 18),
                  ),
                  const SizedBox(width: 12),
                  Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text('DELIVER TO', style: LarderTheme.label(size: 11, color: LarderColors.inkMuted)),
                    const Text('214 Larkin St, Apt 4B', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
                  ])),
                  const Icon(Icons.chevron_right, color: LarderColors.inkMuted),
                ]),
              ),
              const SizedBox(height: 12),
              LCard(
                padding: const EdgeInsets.all(4),
                child: Column(children: [
                  for (int i = 0; i < cart.length; i++)
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(border: Border(bottom: BorderSide(color: i < cart.length - 1 ? LarderColors.line : Colors.transparent))),
                      child: Row(children: [
                        DishPlaceholder(tone: toneFor(cart[i].tone), width: 56, height: 56, radius: BorderRadius.circular(10)),
                        const SizedBox(width: 12),
                        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          Text(cart[i].name, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
                          const SizedBox(height: 2),
                          Text('\$${cart[i].price.toStringAsFixed(2)}', style: const TextStyle(fontSize: 12, color: LarderColors.inkSoft)),
                        ])),
                        Container(
                          decoration: BoxDecoration(
                            border: Border.all(color: LarderColors.line),
                            borderRadius: BorderRadius.circular(LarderRadius.pill),
                          ),
                          padding: const EdgeInsets.all(2),
                          child: Row(mainAxisSize: MainAxisSize.min, children: [
                            InkWell(onTap: () => notifier.updateQty(i, -1), child: const SizedBox(width: 26, height: 26, child: Icon(Icons.remove, size: 12))),
                            SizedBox(width: 20, child: Text('${cart[i].qty}', textAlign: TextAlign.center, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600))),
                            InkWell(onTap: () => notifier.updateQty(i, 1), child: const SizedBox(width: 26, height: 26, child: Icon(Icons.add, size: 12))),
                          ]),
                        ),
                      ]),
                    ),
                ]),
              ),
              const SizedBox(height: 12),
              LCard(
                child: Column(children: [
                  for (final row in [['Subtotal', subtotal], ['Delivery', delivery], ['Service fee', service], ['Courier tip', tip]])
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 6),
                      child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                        Text(row[0] as String, style: const TextStyle(fontSize: 13, color: LarderColors.inkSoft)),
                        Text('\$${(row[1] as double).toStringAsFixed(2)}', style: const TextStyle(fontSize: 13, color: LarderColors.inkSoft)),
                      ]),
                    ),
                  const Divider(color: LarderColors.line),
                  Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                    const Text('Total', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
                    Text('\$${total.toStringAsFixed(2)}', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
                  ]),
                ]),
              ),
            ],
          ),
        ),
        Container(
          padding: const EdgeInsets.fromLTRB(20, 14, 20, 30),
          decoration: const BoxDecoration(border: Border(top: BorderSide(color: LarderColors.line))),
          child: SizedBox(
            width: double.infinity, height: 54,
            child: ElevatedButton(
              onPressed: () => context.push('/tracking'),
              style: ElevatedButton.styleFrom(
                backgroundColor: LarderColors.accent, foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(LarderRadius.md)),
              ),
              child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                const Text('Place order', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600)),
                Text('\$${total.toStringAsFixed(2)}', style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600)),
              ]),
            ),
          ),
        ),
      ]),
    );
  }
}
