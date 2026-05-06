import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../app/theme.dart';
import '../data.dart';
import '../state/cart.dart';
import '../widgets/dish_placeholder.dart';
import '../widgets/ui.dart';

class DishDetailScreen extends ConsumerStatefulWidget {
  final String restaurantId;
  final String dishId;
  const DishDetailScreen({super.key, required this.restaurantId, required this.dishId});
  @override
  ConsumerState<DishDetailScreen> createState() => _DishDetailScreenState();
}

class _DishDetailScreenState extends ConsumerState<DishDetailScreen> {
  String _size = 'reg';
  String _protein = 'chick';
  final Set<String> _extras = {};
  int _qty = 1;
  final _noteCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final r = restaurants.firstWhere((x) => x.id == widget.restaurantId, orElse: () => restaurants[0]);
    final d = dishes['olive']!.firstWhere((x) => x.id == widget.dishId, orElse: () => dishes['olive']![0]);

    double optPrice(String key, String id) =>
        dishOptions.firstWhere((g) => g.key == key).options.firstWhere((o) => o.id == id).price;
    final sizeP = optPrice('size', _size);
    final protP = optPrice('protein', _protein);
    final extP = _extras.fold<double>(0, (s, id) =>
        s + dishOptions.firstWhere((g) => g.key == 'extras').options.firstWhere((o) => o.id == id).price);
    final total = (d.price + sizeP + protP + extP) * _qty;

    return Scaffold(
      backgroundColor: LarderColors.bg,
      body: Stack(children: [
        ListView(
          padding: EdgeInsets.zero,
          children: [
            Stack(children: [
              DishPlaceholder(label: d.name, tone: toneFor(d.tone), width: double.infinity, height: 280),
              Positioned(
                top: 50, left: 16,
                child: RoundIconButton(icon: Icons.chevron_left, onPressed: () => context.go('/restaurant/${r.id}')),
              ),
            ]),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 140),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Expanded(child: Text(d.name, style: LarderTheme.serif(28))),
                    const SizedBox(width: 14),
                    Text('\$${d.price.toStringAsFixed(2)}', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
                  ]),
                  const SizedBox(height: 4),
                  Text('from ${r.name}', style: const TextStyle(fontSize: 13, color: LarderColors.inkSoft)),
                  const SizedBox(height: 12),
                  Text(d.desc, style: const TextStyle(fontSize: 14, height: 1.5, color: LarderColors.inkSoft)),
                  const SizedBox(height: 22),
                  for (final g in dishOptions) _buildGroup(g),
                  const SizedBox(height: 12),
                  const Text('Special instructions', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600)),
                  const SizedBox(height: 10),
                  TextField(
                    controller: _noteCtrl,
                    maxLines: 3,
                    decoration: InputDecoration(
                      hintText: 'Allergies, cooking preferences…',
                      filled: true, fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(LarderRadius.md),
                        borderSide: const BorderSide(color: LarderColors.line),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(LarderRadius.md),
                        borderSide: const BorderSide(color: LarderColors.line),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        // Sticky bottom CTA
        Positioned(
          left: 0, right: 0, bottom: 0,
          child: Container(
            padding: const EdgeInsets.fromLTRB(20, 14, 20, 30),
            decoration: const BoxDecoration(
              color: LarderColors.bg,
              border: Border(top: BorderSide(color: LarderColors.line)),
            ),
            child: Row(children: [
              Container(
                decoration: BoxDecoration(
                  color: Colors.white, border: Border.all(color: LarderColors.line),
                  borderRadius: BorderRadius.circular(LarderRadius.pill),
                ),
                padding: const EdgeInsets.all(3),
                child: Row(children: [
                  IconButton(onPressed: () => setState(() => _qty = (_qty - 1).clamp(1, 99)), icon: const Icon(Icons.remove, size: 16), constraints: const BoxConstraints(minWidth: 34, minHeight: 34), padding: EdgeInsets.zero),
                  SizedBox(width: 24, child: Text('$_qty', textAlign: TextAlign.center, style: const TextStyle(fontWeight: FontWeight.w600))),
                  IconButton(onPressed: () => setState(() => _qty++), icon: const Icon(Icons.add, size: 16), constraints: const BoxConstraints(minWidth: 34, minHeight: 34), padding: EdgeInsets.zero),
                ]),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: SizedBox(
                  height: 52,
                  child: ElevatedButton(
                    onPressed: () {
                      ref.read(cartProvider.notifier).add(CartItem(
                        id: d.id, name: d.name, price: d.price + sizeP + protP + extP, qty: _qty,
                        restaurantId: r.id, restaurantName: r.name, tone: d.tone,
                        customizations: {'size': _size, 'protein': _protein, 'extras': _extras.toList(), 'note': _noteCtrl.text},
                      ));
                      context.go('/restaurant/${r.id}');
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: LarderColors.ink, foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(LarderRadius.md)),
                    ),
                    child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                      const Text('Add to order', style: TextStyle(fontWeight: FontWeight.w600)),
                      Text('\$${total.toStringAsFixed(2)}', style: const TextStyle(fontWeight: FontWeight.w600)),
                    ]),
                  ),
                ),
              ),
            ]),
          ),
        ),
      ]),
    );
  }

  Widget _buildGroup(OptionGroup g) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 22),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(children: [
            Text(g.label, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600)),
            const SizedBox(width: 8),
            Text(g.required ? 'REQUIRED · CHOOSE 1' : 'OPTIONAL',
                style: LarderTheme.label(size: 10, color: LarderColors.inkMuted)),
          ]),
          const SizedBox(height: 10),
          Container(
            decoration: BoxDecoration(
              color: Colors.white, border: Border.all(color: LarderColors.line),
              borderRadius: BorderRadius.circular(LarderRadius.md),
            ),
            child: Column(
              children: [
                for (int i = 0; i < g.options.length; i++)
                  _buildOption(g, g.options[i], i < g.options.length - 1),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOption(OptionGroup g, DishOption o, bool divider) {
    final selected = g.multi
        ? _extras.contains(o.id)
        : (g.key == 'size' ? _size == o.id : _protein == o.id);
    return InkWell(
      onTap: () {
        setState(() {
          if (g.multi) {
            selected ? _extras.remove(o.id) : _extras.add(o.id);
          } else if (g.key == 'size') _size = o.id;
          else _protein = o.id;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          border: Border(bottom: BorderSide(color: divider ? LarderColors.line : Colors.transparent)),
        ),
        child: Row(children: [
          Container(
            width: 20, height: 20,
            decoration: BoxDecoration(
              color: selected ? LarderColors.accent : Colors.transparent,
              shape: g.multi ? BoxShape.rectangle : BoxShape.circle,
              borderRadius: g.multi ? BorderRadius.circular(5) : null,
              border: Border.all(color: selected ? LarderColors.accent : LarderColors.inkMuted, width: 2),
            ),
            child: selected
                ? Icon(g.multi ? Icons.check : Icons.circle, size: g.multi ? 12 : 8, color: Colors.white)
                : null,
          ),
          const SizedBox(width: 12),
          Expanded(child: Text(o.name, style: const TextStyle(fontSize: 14))),
          if (o.price != 0)
            Text('${o.price > 0 ? '+' : ''}\$${o.price.abs().toStringAsFixed(2)}',
                style: const TextStyle(fontSize: 13, color: LarderColors.inkSoft)),
        ]),
      ),
    );
  }
}
