import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../app/theme.dart';
import '../state/cart.dart';

/// Persistent bottom tab bar shell for go_router ShellRoute.
class TabScaffold extends ConsumerWidget {
  final Widget child;
  const TabScaffold({super.key, required this.child});

  static const _tabs = [
    (path: '/home',    label: 'Home',    icon: Icons.home_outlined),
    (path: '/search',  label: 'Browse',  icon: Icons.search),
    (path: '/cart',    label: 'Bag',     icon: Icons.shopping_bag_outlined),
    (path: '/orders',  label: 'Orders',  icon: Icons.access_time),
    (path: '/profile', label: 'You',     icon: Icons.person_outline),
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final location = GoRouterState.of(context).uri.path;
    final cartCount = ref.watch(cartProvider.notifier).count;

    return Scaffold(
      body: child,
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          color: Color(0xEBFFF8F0),
          border: Border(top: BorderSide(color: LarderColors.line)),
        ),
        padding: const EdgeInsets.only(top: 10, bottom: 28, left: 12, right: 12),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            for (final t in _tabs)
              Expanded(
                child: _TabItem(
                  label: t.label,
                  icon: t.icon,
                  active: location == t.path,
                  badge: t.path == '/cart' ? cartCount : 0,
                  onTap: () => context.go(t.path),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _TabItem extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool active;
  final int badge;
  final VoidCallback onTap;
  const _TabItem({required this.label, required this.icon, required this.active, required this.badge, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final color = active ? LarderColors.accent : LarderColors.inkMuted;
    return InkWell(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Stack(
            clipBehavior: Clip.none,
            children: [
              Icon(icon, color: color, size: 22),
              if (badge > 0)
                Positioned(
                  top: -4, right: -8,
                  child: Container(
                    constraints: const BoxConstraints(minWidth: 16, minHeight: 16),
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    decoration: BoxDecoration(
                      color: LarderColors.accent,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      '$badge',
                      style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.w700),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 3),
          Text(label, style: TextStyle(fontSize: 10, fontWeight: FontWeight.w600, color: color)),
        ],
      ),
    );
  }
}
