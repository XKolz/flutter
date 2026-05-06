import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../app/theme.dart';
import '../data.dart';
import '../widgets/dish_placeholder.dart';
import '../widgets/ui.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});
  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final _ctrl = TextEditingController();
  String _q = '';
  static const _recent = ['Poke bowl', 'Vegan pizza', 'Ramen', 'Açaí'];
  static const _filters = ['Under 30 min', 'Free delivery', '4.5★ & up', 'Under \$15', 'Vegetarian', 'New'];

  @override
  Widget build(BuildContext context) {
    final results = restaurants
        .where((r) => _q.isEmpty || r.name.toLowerCase().contains(_q.toLowerCase()) || r.cuisine.toLowerCase().contains(_q.toLowerCase()))
        .toList();
    return SafeArea(
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 14, 20, 8),
            child: Row(children: [
              IconButton(
                icon: const Icon(Icons.chevron_left),
                onPressed: () => context.go('/home'),
              ),
              Expanded(
                child: Container(
                  height: 44,
                  padding: const EdgeInsets.symmetric(horizontal: 14),
                  decoration: BoxDecoration(
                    color: Colors.white, border: Border.all(color: LarderColors.line),
                    borderRadius: BorderRadius.circular(LarderRadius.md),
                  ),
                  child: Row(children: [
                    const Icon(Icons.search, color: LarderColors.inkMuted),
                    const SizedBox(width: 10),
                    Expanded(
                      child: TextField(
                        controller: _ctrl,
                        autofocus: true,
                        decoration: const InputDecoration(
                          hintText: 'Search dishes or restaurants',
                          border: InputBorder.none, isDense: true,
                        ),
                        onChanged: (v) => setState(() => _q = v),
                      ),
                    ),
                  ]),
                ),
              ),
            ]),
          ),
          SizedBox(
            height: 40,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              itemCount: _filters.length,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (_, i) => Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                decoration: BoxDecoration(
                  color: Colors.white, border: Border.all(color: LarderColors.line),
                  borderRadius: BorderRadius.circular(LarderRadius.pill),
                ),
                alignment: Alignment.center,
                child: Text(_filters[i], style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500)),
              ),
            ),
          ),
          Expanded(
            child: _q.isEmpty
              ? ListView(
                  padding: const EdgeInsets.fromLTRB(20, 16, 20, 40),
                  children: [
                    Text('RECENT', style: LarderTheme.label(size: 12)),
                    const SizedBox(height: 8),
                    for (final r in _recent)
                      InkWell(
                        onTap: () { setState(() => _q = r); _ctrl.text = r; },
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: LarderColors.line))),
                          child: Row(children: [
                            const Icon(Icons.access_time, size: 16, color: LarderColors.inkMuted),
                            const SizedBox(width: 12),
                            Expanded(child: Text(r, style: const TextStyle(fontSize: 14))),
                            const Icon(Icons.north_east, size: 14, color: LarderColors.inkMuted),
                          ]),
                        ),
                      ),
                  ],
                )
              : ListView.separated(
                  padding: const EdgeInsets.fromLTRB(20, 8, 20, 40),
                  itemCount: results.length,
                  separatorBuilder: (_, __) => const Divider(color: LarderColors.line, height: 1),
                  itemBuilder: (_, i) {
                    final r = results[i];
                    return ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: DishPlaceholder(tone: toneFor(r.tone), width: 56, height: 56, radius: BorderRadius.circular(10)),
                      title: Text(r.name, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
                      subtitle: Text('${r.cuisine} · ${r.time} min', style: const TextStyle(fontSize: 12, color: LarderColors.inkSoft)),
                      trailing: const Icon(Icons.chevron_right, color: LarderColors.inkMuted),
                      onTap: () => context.push('/restaurant/${r.id}'),
                    );
                  },
                ),
          ),
        ],
      ),
    );
  }
}
