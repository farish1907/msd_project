class FoodDiaryPost {
  int? id;
  String caption;
  String imagePath;

  FoodDiaryPost({this.id, required this.caption, required this.imagePath});

  FoodDiaryPost.fromMap(Map<String, dynamic> map)
    : id = map['id'],
      caption = map['caption'] ?? "",
      imagePath = map['imagePath'] ?? "";

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'caption': caption,
      'imagePath': imagePath,
    };
  }
}
