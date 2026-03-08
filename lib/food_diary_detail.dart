import 'dart:io';
import 'package:flutter/material.dart';
import 'model/food_diary.dart';

class FoodDiaryDetailScreen extends StatelessWidget {
  final FoodDiaryPost post;
  const FoodDiaryDetailScreen({super.key, required this.post});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF8DAA91),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Hero(
              tag: 'img-${post.id}',
              child: Image.file(
                File(post.imagePath),
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(25),
              child: Text(
                post.caption,
                style: const TextStyle(fontSize: 18, height: 1.5),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
