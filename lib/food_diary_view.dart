import 'dart:io';
import 'package:flutter/material.dart';
import 'db/database_helper.dart';
import 'model/food_diary.dart';
import 'food_diary_add.dart';
import 'food_diary_detail.dart';

class ViewFoodDiaryScreen extends StatefulWidget {
  const ViewFoodDiaryScreen({super.key});
  @override
  State<ViewFoodDiaryScreen> createState() => _ViewFoodDiaryScreenState();
}

class _ViewFoodDiaryScreenState extends State<ViewFoodDiaryScreen> {
  final DbHelper helper = DbHelper();

  Future<void> _confirmDelete(int id) async {
    return showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text("Delete Entry?"),
        content: const Text("Are you sure you want to remove this photo?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red[400],
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            onPressed: () async {
              await helper.deletePost(id);
              if (!mounted) return;
              Navigator.pop(context);
              setState(() {});
            },
            child: const Text("Delete"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // 1. Sage Green App Bar
      appBar: AppBar(
        title: const Text(
          'Food Diary',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.1,
          ),
        ),
        backgroundColor: const Color(0xFF8DAA91),
        elevation: 0,
        centerTitle: true,
      ),

      // 2. The Enhanced Background
      body: Stack(
        children: [
          // Background Gradient
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color(0xFFE8F0E9),
                  Colors.white,
                ], // Light sage to pure white
              ),
            ),
          ),

          // Background Pattern (Subtle Icons)
          Opacity(
            opacity: 0.03, // Keep it very faint
            child: GridView.builder(
              physics:
                  const NeverScrollableScrollPhysics(), // Don't scroll the background
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 4,
              ),
              itemBuilder: (context, index) =>
                  const Icon(Icons.restaurant_menu, size: 40),
            ),
          ),

          // 3. The Foreground Content
          FutureBuilder<List<FoodDiaryPost>>(
            future: helper.getDiary(),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(
                  child: CircularProgressIndicator(color: Color(0xFF8DAA91)),
                );
              }

              if (!snapshot.hasData || snapshot.data!.isEmpty) {
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.cloud_off, size: 80, color: Colors.grey[300]),
                      const SizedBox(height: 16),
                      const Text(
                        "Your diary is empty.",
                        style: TextStyle(color: Colors.grey, fontSize: 18),
                      ),
                    ],
                  ),
                );
              }

              return GridView.builder(
                padding: const EdgeInsets.all(16),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  childAspectRatio: 0.85,
                ),
                itemCount: snapshot.data!.length,
                itemBuilder: (context, index) {
                  final item = snapshot.data![index];
                  return GestureDetector(
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => FoodDiaryDetailScreen(post: item),
                      ),
                    ),
                    child: Hero(
                      tag: 'img-${item.id}',
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(24),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.08),
                              blurRadius: 12,
                              offset: const Offset(0, 6),
                            ),
                          ],
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(24),
                          child: Stack(
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  Expanded(
                                    child: Image.file(
                                      File(item.imagePath),
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                  Material(
                                    // Prevents text distortion during Hero animation
                                    color: Colors.transparent,
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                        vertical: 12,
                                        horizontal: 8,
                                      ),
                                      child: Text(
                                        item.caption,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        textAlign: TextAlign.center,
                                        style: const TextStyle(
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              // High-Visibility Delete Button
                              Positioned(
                                top: 10,
                                right: 10,
                                child: GestureDetector(
                                  onTap: () => _confirmDelete(item.id!),
                                  child: Container(
                                    padding: const EdgeInsets.all(6),
                                    decoration: const BoxDecoration(
                                      color: Colors.white,
                                      shape: BoxShape.circle,
                                    ),
                                    child: const Icon(
                                      Icons.delete_outline,
                                      color: Colors.redAccent,
                                      size: 20,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
                },
              );
            },
          ),
        ],
      ),

      // 4. Floating Action Button
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const AddFoodDiaryScreen(imagePath: ""),
            ),
          );
          setState(() {});
        },
        backgroundColor: const Color(0xFF8DAA91),
        icon: const Icon(Icons.add_a_photo, color: Colors.white),
        label: const Text("Add Meal", style: TextStyle(color: Colors.white)),
      ),
    );
  }
}
