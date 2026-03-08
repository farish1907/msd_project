class FoodItem {
  final String name;
  final int calories;
  final String imageUrl;
  final String recipe;

  FoodItem({
    required this.name,
    required this.calories,
    required this.imageUrl,
    required this.recipe,
  });
}

final List<FoodItem> foodDatabase = [
  FoodItem(
    name: "Avocado Toast",
    calories: 250,
    imageUrl:
        "https://images.unsplash.com/photo-1525351484163-7529414344d8?w=500",
    recipe: "1. Toast bread. 2. Mash avocado. 3. Season and serve.",
  ),
  FoodItem(
    name: "Grilled Salmon",
    calories: 450,
    imageUrl:
        "https://images.unsplash.com/photo-1467003909585-2f8a72700288?w=500",
    recipe: "1. Season salmon. 2. Grill 6 mins per side.",
  ),
  FoodItem(
    name: "Greek Salad",
    calories: 180,
    imageUrl:
        "https://images.unsplash.com/photo-1540189549336-e6e99c3679fe?w=500",
    recipe: "1. Chop veggies. 2. Add feta and olive oil.",
  ),
  FoodItem(
    name: "Oatmeal",
    calories: 300,
    imageUrl:
        "https://images.unsplash.com/photo-1517673132405-a56a62b18caf?w=500",
    recipe: "1. Boil oats. 2. Add berries.",
  ),
  FoodItem(
    name: "Quinoa Bowl",
    calories: 380,
    imageUrl:
        "https://images.unsplash.com/photo-1512621776951-a57141f2eefd?w=500",
    recipe: "1. Cook quinoa. 2. Add roasted chickpeas.",
  ),
  FoodItem(
    name: "Boiled Eggs",
    calories: 155,
    imageUrl:
        "https://images.unsplash.com/photo-1482049016688-2d3e1b311543?w=500",
    recipe: "1. Boil for 9 mins. 2. Peel and season.",
  ),
  FoodItem(
    name: "Chicken Stir-fry",
    calories: 420,
    imageUrl:
        "https://images.unsplash.com/photo-1529006557810-274b9b2fc783?w=500",
    recipe: "1. Sauté chicken. 2. Add veggies and soy sauce.",
  ),
  FoodItem(
    name: "Greek Yogurt",
    calories: 120,
    imageUrl:
        "https://images.unsplash.com/photo-1488477181946-6428a0291777?w=500",
    recipe: "1. Mix with nuts. 2. Add honey.",
  ),
  FoodItem(
    name: "Sweet Potato",
    calories: 112,
    imageUrl:
        "https://images.unsplash.com/photo-1518977676601-b53f82aba655?w=500",
    recipe: "1. Bake at 200C. 2. Top with cinnamon.",
  ),
  FoodItem(
    name: "Green Smoothie",
    calories: 150,
    imageUrl:
        "https://images.unsplash.com/photo-1610970881699-44a5587cabec?w=500",
    recipe: "1. Blend spinach, apple, and water.",
  ),
];
