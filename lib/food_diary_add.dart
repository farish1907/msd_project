import 'dart:io';
import 'package:flutter/material.dart';
import 'db/database_helper.dart';
import 'model/food_diary.dart';
import 'take_picture.dart';

class AddFoodDiaryScreen extends StatefulWidget {
  final String imagePath;
  const AddFoodDiaryScreen({super.key, required this.imagePath});
  @override
  State<AddFoodDiaryScreen> createState() => _AddFoodDiaryScreenState();
}

class _AddFoodDiaryScreenState extends State<AddFoodDiaryScreen> {
  final captionController = TextEditingController();
  final DbHelper helper = DbHelper();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('New Entry'),
        backgroundColor: const Color(0xFF8DAA91),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(30),
        child: Column(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: widget.imagePath.isEmpty
                  ? Container(
                      height: 250,
                      width: 250,
                      color: Colors.grey[200],
                      child: const Icon(Icons.camera_alt),
                    )
                  : Image.file(
                      File(widget.imagePath),
                      height: 250,
                      width: 250,
                      fit: BoxFit.cover,
                    ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const TakePictureScreen(),
                ),
              ),
              child: const Text("Take Photo"),
            ),
            const SizedBox(height: 30),
            TextField(
              controller: captionController,
              maxLines: 4,
              decoration: const InputDecoration(
                hintText: 'Add a description...',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 30),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF8DAA91),
                  foregroundColor: Colors.white,
                ),
                onPressed: () async {
                  if (widget.imagePath.isNotEmpty &&
                      captionController.text.isNotEmpty) {
                    await helper.insertToDiary(
                      FoodDiaryPost(
                        caption: captionController.text,
                        imagePath: widget.imagePath,
                      ),
                    );
                    if (!mounted) return;
                    Navigator.of(context).popUntil((route) => route.isFirst);
                  }
                },
                child: const Text("Save to Diary"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
