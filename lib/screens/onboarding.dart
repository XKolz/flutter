import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../app/theme.dart';
import '../widgets/dish_placeholder.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: LarderColors.bg,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(28, 40, 28, 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: LarderColors.accentSoft,
                    borderRadius: BorderRadius.circular(LarderRadius.pill),
                  ),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.auto_awesome, size: 14, color: LarderColors.accent),
                      SizedBox(width: 6),
                      Text('AI MEAL PICKS',
                          style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: LarderColors.accent, letterSpacing: 0.8)),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 28),
              Text('Delicious,', style: LarderTheme.serif(54)),
              Text.rich(TextSpan(children: [
                TextSpan(text: 'effortless.',
                    style: LarderTheme.serif(54, style: FontStyle.italic, color: LarderColors.accent)),
              ])),
              const SizedBox(height: 20),
              const Text(
                'Larder learns what you love and brings it to your door in under 30 minutes.',
                style: TextStyle(fontSize: 16, height: 1.5, color: LarderColors.inkSoft),
              ),
              Expanded(
                child: Center(
                  child: AspectRatio(
                    aspectRatio: 1,
                    child: Stack(children: [
                      Positioned.fill(
                        left: MediaQuery.of(context).size.width * 0.06,
                        top: MediaQuery.of(context).size.width * 0.06,
                        child: const DishPlaceholder(
                          label: 'hero · food composition',
                          tone: LarderColors.toneYellow,
                          radius: BorderRadius.all(Radius.circular(20)),
                        ),
                      ),
                    ]),
                  ),
                ),
              ),
              SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton.icon(
                  onPressed: () => context.go('/home'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: LarderColors.ink,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(LarderRadius.lg)),
                  ),
                  icon: const Text('Get started', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                  label: const Icon(Icons.arrow_forward),
                ),
              ),
              const SizedBox(height: 12),
              const Center(
                child: Text.rich(TextSpan(children: [
                  TextSpan(text: 'Already have an account? ', style: TextStyle(color: LarderColors.inkSoft, fontSize: 13)),
                  TextSpan(text: 'Sign in', style: TextStyle(color: LarderColors.ink, fontSize: 13, fontWeight: FontWeight.w600)),
                ])),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
