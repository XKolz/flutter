/// Mock app data — swap for API calls in production.

class Restaurant {
  final String id, name, cuisine, time, fee, priceLevel, distance;
  final double rating;
  final int reviews;
  final List<String> tags;
  final String tone;
  final String? promo;

  const Restaurant({
    required this.id, required this.name, required this.cuisine,
    required this.rating, required this.reviews,
    required this.time, required this.fee, required this.tags,
    required this.tone, required this.priceLevel, required this.distance,
    this.promo,
  });
}

class Dish {
  final String id, name, desc, tone;
  final double price;
  final List<String> tags;
  final bool popular;

  const Dish({
    required this.id, required this.name, required this.desc,
    required this.price, required this.tone,
    this.tags = const [], this.popular = false,
  });
}

class DishOption {
  final String id, name;
  final double price;
  const DishOption(this.id, this.name, this.price);
}

class OptionGroup {
  final String key, label;
  final bool required;
  final bool multi;
  final List<DishOption> options;
  const OptionGroup({
    required this.key, required this.label,
    this.required = false, this.multi = false,
    required this.options,
  });
}

class AiSuggestion {
  final String id, title, reason, dish, restaurant, eta, tone;
  const AiSuggestion({
    required this.id, required this.title, required this.reason,
    required this.dish, required this.restaurant, required this.eta,
    required this.tone,
  });
}

class PastOrder {
  final String id, date, restaurant, status, tone;
  final List<String> items;
  final double total;
  const PastOrder({
    required this.id, required this.date, required this.restaurant,
    required this.items, required this.total, required this.status,
    required this.tone,
  });
}

// ─── Mock data ───────────────────────────────────────────

const categories = ['All', 'Bowls', 'Pizza', 'Sushi', 'Burgers', 'Asian', 'Mexican', 'Salads', 'Desserts', 'Coffee'];

const restaurants = <Restaurant>[
  Restaurant(id: 'olive', name: 'Olive & Stone', cuisine: 'Mediterranean', rating: 4.8, reviews: 1204, time: '20–30', fee: '\$1.99', tags: ['Healthy', 'Bowls'], tone: 'green', priceLevel: '\$\$', distance: '0.4 mi', promo: 'Free delivery over \$25'),
  Restaurant(id: 'nori', name: 'Nori House', cuisine: 'Japanese · Sushi', rating: 4.7, reviews: 892, time: '25–35', fee: '\$2.49', tags: ['Sushi'], tone: 'slate', priceLevel: '\$\$\$', distance: '0.9 mi'),
  Restaurant(id: 'cascade', name: 'Cascade Pizzeria', cuisine: 'Neapolitan pizza', rating: 4.9, reviews: 2310, time: '15–25', fee: '\$0.99', tags: ['Pizza'], tone: 'yellow', priceLevel: '\$\$', distance: '0.3 mi', promo: '20% off first order'),
  Restaurant(id: 'mesa', name: 'Mesa Taqueria', cuisine: 'Mexican', rating: 4.6, reviews: 540, time: '15–25', fee: '\$1.49', tags: ['Tacos'], tone: 'brown', priceLevel: '\$', distance: '0.6 mi'),
  Restaurant(id: 'pepper', name: 'Pepper & Pine', cuisine: 'Farm to table', rating: 4.9, reviews: 344, time: '30–40', fee: '\$2.99', tags: ['Seasonal'], tone: 'green', priceLevel: '\$\$\$', distance: '1.2 mi'),
  Restaurant(id: 'waves', name: 'Waves Poke', cuisine: 'Hawaiian · Poke', rating: 4.5, reviews: 678, time: '20–30', fee: '\$1.99', tags: ['Bowls'], tone: 'plum', priceLevel: '\$\$', distance: '0.5 mi'),
];

const dishes = <String, List<Dish>>{
  'olive': [
    Dish(id: 'd1', name: 'Harvest Grain Bowl', price: 14.50, desc: 'Farro, roasted squash, labneh, pomegranate, mint.', tags: ['veg'], tone: 'green', popular: true),
    Dish(id: 'd2', name: 'Chicken Shawarma Plate', price: 16.00, desc: 'Spiced chicken, tahini, pickled turnips, saffron rice.', tone: 'yellow', popular: true),
    Dish(id: 'd3', name: 'Smoked Eggplant Dip', price: 8.50, desc: 'Charred eggplant, garlic, olive oil, warm pita.', tags: ['veg'], tone: 'plum'),
    Dish(id: 'd4', name: 'Fattoush Salad', price: 11.00, desc: 'Crisp greens, sumac dressing, toasted pita.', tags: ['veg'], tone: 'green'),
    Dish(id: 'd5', name: 'Lamb Kofta', price: 18.00, desc: 'Grilled lamb skewers, yogurt, fresh herbs.', tone: 'brown'),
  ],
};

const dishOptions = <OptionGroup>[
  OptionGroup(key: 'size', label: 'Size', required: true, options: [
    DishOption('reg', 'Regular', 0),
    DishOption('lrg', 'Large', 4),
  ]),
  OptionGroup(key: 'protein', label: 'Protein', required: true, options: [
    DishOption('chick', 'Grilled chicken', 0),
    DishOption('salm', 'Salmon', 3),
    DishOption('tofu', 'Crispy tofu', 0),
    DishOption('none', 'No protein', -2),
  ]),
  OptionGroup(key: 'extras', label: 'Add-ons', multi: true, options: [
    DishOption('avo', 'Avocado', 2.5),
    DishOption('egg', 'Soft egg', 1.5),
    DishOption('feta', 'Feta cheese', 1.5),
    DishOption('nuts', 'Toasted almonds', 1),
  ]),
];

const aiSuggestions = <AiSuggestion>[
  AiSuggestion(id: 'ai1', title: 'Light & bright', reason: 'Matches your weekday pattern — fresh greens, under 600 kcal.', dish: 'Harvest Grain Bowl', restaurant: 'Olive & Stone', eta: '24 min', tone: 'green'),
  AiSuggestion(id: 'ai2', title: 'Comfort Friday', reason: 'You ordered pizza 3 Fridays in a row. Cascade is on your path.', dish: 'Margherita Di Bufala', restaurant: 'Cascade Pizzeria', eta: '18 min', tone: 'yellow'),
  AiSuggestion(id: 'ai3', title: 'Try something new', reason: 'Highly rated near you, within your usual \$14–22 range.', dish: 'Spicy Tuna Don', restaurant: 'Nori House', eta: '28 min', tone: 'slate'),
];

const orderHistory = <PastOrder>[
  PastOrder(id: 'o1', date: 'Yesterday', restaurant: 'Cascade Pizzeria', items: ['Margherita Di Bufala', 'Caesar'], total: 28.40, status: 'Delivered', tone: 'yellow'),
  PastOrder(id: 'o2', date: 'Apr 14', restaurant: 'Olive & Stone', items: ['Harvest Grain Bowl'], total: 16.50, status: 'Delivered', tone: 'green'),
  PastOrder(id: 'o3', date: 'Apr 11', restaurant: 'Nori House', items: ['Chef\u2019s selection 12 pc'], total: 42.00, status: 'Delivered', tone: 'slate'),
  PastOrder(id: 'o4', date: 'Apr 07', restaurant: 'Mesa Taqueria', items: ['Al pastor × 3', 'Horchata'], total: 19.25, status: 'Delivered', tone: 'brown'),
];
