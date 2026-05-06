# Larder — Flutter implementation

Production Flutter port of the Larder food delivery app design (see `../Larder.html` for the interactive spec).

## Stack

| Concern | Choice | Why |
|---|---|---|
| **State** | `flutter_riverpod` | Type-safe, testable, scales well past the prototype |
| **Routing** | `go_router` | Declarative, deep-link friendly, shell routes for tabs |
| **Theme** | Custom `ThemeData` (Material 3 base) | Neutral Material foundation + exact Larder tokens |
| **Fonts** | `google_fonts` | Inter (UI) + Instrument Serif (editorial) — no asset bundling |
| **Images** | Placeholders (`DishPlaceholder`) | TODO-marked; swap to `cached_network_image` when assets arrive |

## Run

```bash
cd flutter
flutter pub get
flutter run
```

Requires Flutter 3.19+ / Dart 3.3+.

## Project layout

```
lib/
├── main.dart              # app entry
├── app/
│   ├── theme.dart         # LarderColors, LarderSpace, LarderRadius, serif helper
│   └── router.dart        # go_router config + ShellRoute for bottom tabs
├── data.dart              # mock data + models (Restaurant, Dish, etc.)
├── state/
│   └── cart.dart          # Riverpod StateNotifier for the cart
├── widgets/
│   ├── dish_placeholder.dart  # striped monospace-labeled food placeholder
│   ├── ui.dart                # Pill, RoundIconButton, LCard, toneFor()
│   └── tab_scaffold.dart      # persistent bottom nav shell
└── screens/
    ├── onboarding.dart
    ├── home.dart
    ├── search.dart
    ├── restaurant.dart
    ├── dish_detail.dart
    ├── cart.dart
    ├── tracking.dart
    ├── orders.dart
    ├── profile.dart
    └── ai_picks.dart
```

## Design tokens (quick reference)

### Colors
| Token | Hex | Usage |
|---|---|---|
| `bg` | `#FFF8F0` | App background (warm cream) |
| `bgCard` | `#FFFFFF` | Cards, list rows |
| `ink` | `#1A1612` | Primary text, CTAs |
| `inkSoft` | `#6B5D50` | Secondary text |
| `inkMuted` | `#A59889` | Tertiary / icons |
| `line` | `#ECDDC9` | Hairline dividers, borders |
| `accent` | `#E2511C` | Single accent — CTAs, highlights |
| `accentSoft` | `#FDE7DB` | Accent backgrounds (pills, chips) |

### Radius
- `sm` 8 — small pills, inline buttons
- `md` 12 — inputs, chips
- `lg` 16 — cards
- `xl` 20 — feature cards, hero
- `pill` 999 — tag pills, CTA pills

### Spacing
Multiples of 4: `xs 4 · sm 8 · md 12 · lg 16 · xl 20 · xxl 28`.

### Type
- **Display / editorial:** Instrument Serif — use `LarderTheme.serif(size)` for hero titles, screen H1s, card numbers.
- **UI:** Inter — default via `ThemeData.textTheme`.
- **Labels:** `LarderTheme.label()` — uppercase, tracking 0.08em, weight 600.

## Screens (10 total)

1. **Onboarding** — hero pitch + AI callout + CTA
2. **Home** — location, search, AI hero card, categories, popular rail, all restaurants
3. **Search** — autofocus input, filter chips, recents, live filtering
4. **Restaurant detail** — hero, info card, sticky section tabs, menu
5. **Dish detail** — customization groups (size / protein / extras), notes, sticky add-to-order CTA
6. **Cart / Checkout** — delivery, items with qty, breakdown, payment, place-order CTA
7. **Live tracking** — animated map with route, progress stages, courier card
8. **Orders** — active order card + past-order history with reorder
9. **Profile** — user card, stats, grouped settings
10. **AI picks** — dark mode editorial screen, 3 reasoned suggestions

## Where to plug real data

- `lib/data.dart` — replace the `const` lists with providers that hit your API
- `lib/state/cart.dart` — already a `StateNotifier`; persist to disk with `shared_preferences` if needed
- `DishPlaceholder` usages — search for `DishPlaceholder(` and swap in `CachedNetworkImage(imageUrl: …)`
- `lib/screens/tracking.dart` — the `_MapPainter` is a sketch; swap for `google_maps_flutter` or `flutter_map`

## Known TODOs

- [ ] Replace placeholders with real food imagery
- [ ] Wire real map + courier location stream
- [ ] Persist cart + user prefs across launches
- [ ] Auth flow (currently skipped — jumps straight to Home from Onboarding)
- [ ] Empty / error / loading states on API-backed screens
