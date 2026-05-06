import 'package:go_router/go_router.dart';
import 'package:flutter/material.dart';
import '../screens/onboarding.dart';
import '../screens/home.dart';
import '../screens/search.dart';
import '../screens/restaurant.dart';
import '../screens/dish_detail.dart';
import '../screens/cart.dart';
import '../screens/tracking.dart';
import '../screens/orders.dart';
import '../screens/profile.dart';
import '../screens/ai_picks.dart';
import '../widgets/tab_scaffold.dart';

final appRouter = GoRouter(
  initialLocation: '/onboarding',
  routes: [
    GoRoute(path: '/onboarding', builder: (c, s) => const OnboardingScreen()),
    GoRoute(path: '/ai', builder: (c, s) => const AiPicksScreen()),
    GoRoute(path: '/restaurant/:id', builder: (c, s) => RestaurantScreen(id: s.pathParameters['id']!)),
    GoRoute(
      path: '/dish/:rid/:did',
      builder: (c, s) => DishDetailScreen(
        restaurantId: s.pathParameters['rid']!,
        dishId: s.pathParameters['did']!,
      ),
    ),
    GoRoute(path: '/tracking', builder: (c, s) => const TrackingScreen()),
    // Shell with persistent bottom tab bar
    ShellRoute(
      builder: (c, s, child) => TabScaffold(child: child),
      routes: [
        GoRoute(path: '/home',    builder: (c, s) => const HomeScreen()),
        GoRoute(path: '/search',  builder: (c, s) => const SearchScreen()),
        GoRoute(path: '/cart',    builder: (c, s) => const CartScreen()),
        GoRoute(path: '/orders',  builder: (c, s) => const OrdersScreen()),
        GoRoute(path: '/profile', builder: (c, s) => const ProfileScreen()),
      ],
    ),
  ],
);
