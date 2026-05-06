import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'app/router.dart';
import 'app/theme.dart';

void main() {
  runApp(const ProviderScope(child: LarderApp()));
}

class LarderApp extends ConsumerWidget {
  const LarderApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp.router(
      title: 'Larder',
      debugShowCheckedModeBanner: false,
      theme: LarderTheme.light(),
      routerConfig: appRouter,
    );
  }
}
