import 'package:flutter/material.dart';
import 'model/food_item.dart';
import 'recipe_detail.dart';

class HealthDashboard extends StatelessWidget {
  final int waterCount;
  final double bmi;
  final String bmiStatus;
  final VoidCallback onNavigateToWater;

  const HealthDashboard({
    super.key,
    required this.waterCount,
    required this.bmi,
    required this.bmiStatus,
    required this.onNavigateToWater,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9FBF9),
      appBar: AppBar(
        title: const Text("Health Segment"),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(vertical: 20),
        children: [
          // 1. Action Cards (Water & BMI)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              children: [
                _buildActionCard(
                  context,
                  title: "Hydration",
                  subtitle: "$waterCount / 8 glasses",
                  icon: Icons.water_drop,
                  color: const Color(0xFF8DAA91),
                  onTap: onNavigateToWater,
                ),
                const SizedBox(height: 16),
                _buildActionCard(
                  context,
                  title: "BMI Status",
                  subtitle: bmi == 0
                      ? "Not Calculated"
                      : "${bmi.toStringAsFixed(1)} ($bmiStatus)",
                  icon: Icons.monitor_weight,
                  color: const Color(0xFF6E8D73),
                  onTap: null,
                ),
              ],
            ),
          ),

          const SizedBox(height: 30),

          // 2. FOOD ITEM SECTION HEADER
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: Text(
              "Recommended Recipes",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(height: 10),

          // 3. VERTICAL FOOD LIST
          // We use shrinkWrap so this list doesn't try to take infinite height
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            padding: const EdgeInsets.symmetric(horizontal: 20),
            itemCount: foodDatabase.length,
            itemBuilder: (context, index) {
              final food = foodDatabase[index];
              return _buildVerticalFoodCard(context, food);
            },
          ),
        ],
      ),
    );
  }

  // UPDATED: Vertical Card Style (Row-based)
  Widget _buildVerticalFoodCard(BuildContext context, FoodItem food) {
    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => RecipeDetailScreen(food: food)),
      ),
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.03),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            // Left Side: Small Square Image
            ClipRRect(
              borderRadius: BorderRadius.circular(15),
              child: Image.network(
                food.imageUrl,
                height: 70,
                width: 70,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(width: 16),
            // Middle: Text Info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    food.name,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    "${food.calories} kcal",
                    style: const TextStyle(
                      color: Color(0xFF8DAA91),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
            // Right Side: Small Arrow
            const Icon(Icons.arrow_forward_ios, size: 14, color: Colors.grey),
          ],
        ),
      ),
    );
  }

  // Action card helper (unchanged)
  Widget _buildActionCard(
    BuildContext context, {
    required String title,
    required String subtitle,
    required IconData icon,
    required Color color,
    VoidCallback? onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: color.withOpacity(0.3),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            Icon(icon, color: Colors.white, size: 30),
            const SizedBox(width: 15),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
                Text(
                  subtitle,
                  style: const TextStyle(color: Colors.white70, fontSize: 14),
                ),
              ],
            ),
            const Spacer(),
            if (onTap != null)
              const Icon(
                Icons.arrow_forward_ios,
                color: Colors.white,
                size: 16,
              ),
          ],
        ),
      ),
    );
  }
}
