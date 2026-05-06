import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../app/theme.dart';
import '../data.dart';
import '../state/cart.dart';
import '../widgets/dish_placeholder.dart';
import '../widgets/ui.dart';

class AiPicksScreen extends ConsumerWidget {
  const AiPicksScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: LarderColors.ink,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 14, 20, 40),
          children: [
            RoundIconButton(
              icon: Icons.chevron_left,
              bg: Colors.white.withOpacity(0.08),
              fg: Colors.white,
              onPressed: () => context.go('/home'),
            ),
            const SizedBox(height: 14),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: LarderColors.accent.withOpacity(0.2),
                borderRadius: BorderRadius.circular(LarderRadius.pill),
              ),
              child: Row(mainAxisSize: MainAxisSize.min, children: [
                const Icon(Icons.auto_awesome, size: 13, color: LarderColors.accent),
                const SizedBox(width: 6),
                Text('AI PICKS · 4:15 PM',
                    style: LarderTheme.label(size: 11, color: LarderColors.accent)),
              ]),
            ),
            const SizedBox(height: 14),
            Text('Three ideas,', style: LarderTheme.serif(42, color: Colors.white)),
            Text('just for Thursday.',
                style: LarderTheme.serif(42, color: LarderColors.accent, style: FontStyle.italic)),
            const SizedBox(height: 14),
            Text(
              "I looked at your last 30 days. You tend to go lighter midweek and crave something warm after 6 PM. Here's what I'd order:",
              style: TextStyle(fontSize: 14, height: 1.5, color: Colors.white.withOpacity(0.6)),
            ),
            const SizedBox(height: 20),
            for (int i = 0; i < aiSuggestions.length; i++) ...[
              _SuggestionCard(index: i, suggestion: aiSuggestions[i]),
              const SizedBox(height: 14),
            ],
          ],
        ),
      ),
    );
  }
}

class _SuggestionCard extends ConsumerWidget {
  final int index;
  final AiSuggestion suggestion;
  const _SuggestionCard({required this.index, required this.suggestion});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(LarderRadius.xl),
        border: Border.all(color: Colors.white.withOpacity(0.08)),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          DishPlaceholder(tone: toneFor(suggestion.tone), width: 76, height: 76, radius: BorderRadius.circular(12)),
          const SizedBox(width: 14),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('0${index + 1} · ${suggestion.title}'.toUpperCase(),
                  style: LarderTheme.label(size: 10, color: LarderColors.accent)),
              const SizedBox(height: 4),
              Text(suggestion.dish, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Colors.white)),
              const SizedBox(height: 2),
              Text('${suggestion.restaurant} · ${suggestion.eta}',
                  style: TextStyle(fontSize: 12, color: Colors.white.withOpacity(0.6))),
            ]),
          ),
        ]),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: LarderColors.accent.withOpacity(0.1),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const Icon(Icons.auto_awesome, size: 14, color: LarderColors.accent),
            const SizedBox(width: 8),
            Expanded(child: Text(suggestion.reason,
                style: TextStyle(fontSize: 12, height: 1.5, color: Colors.white.withOpacity(0.85)))),
          ]),
        ),
        const SizedBox(height: 12),
        Row(children: [
          Expanded(
            child: SizedBox(
              height: 40,
              child: ElevatedButton(
                onPressed: () {
                  ref.read(cartProvider.notifier).add(CartItem(
                    id: 'ai-${suggestion.id}', name: suggestion.dish, price: 15.50, qty: 1,
                    restaurantId: 'olive', restaurantName: suggestion.restaurant, tone: suggestion.tone,
                  ));
                  context.go('/cart');
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: LarderColors.accent, foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                ),
                child: const Text('Order now', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
              ),
            ),
          ),
          const SizedBox(width: 8),
          Container(
            width: 40, height: 40,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.08),
              border: Border.all(color: Colors.white.withOpacity(0.12)),
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(Icons.close, color: Colors.white, size: 18),
          ),
        ]),
      ]),
    );
  }
}
