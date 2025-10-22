import 'dart:math';
import 'package:cloud_firestore/cloud_firestore.dart';

Future<void> uploadCategoryDataToFirestore() async {
  final CollectionReference ref =
      FirebaseFirestore.instance.collection("Category");

  for (final CategoryModel place in groceryCategory) {
    // Tạo ID duy nhất cho mỗi category
    final String id =
        DateTime.now().toIso8601String() + Random().nextInt(1000).toString();
    ref.doc("das");
    // Upload dữ liệu lên Firestore
    await ref.doc(id).set(place.toMap());
  }
}

class CategoryModel {
  String image;
  String name;

  CategoryModel({
    required this.image,
    required this.name,
  });

  // Convert CategoryModel sang Map để lưu Firestore
  Map<String, dynamic> toMap() {
    return {
      'image': image,
      'name': name,
    };
  }
}

List<CategoryModel> groceryCategory = [
  CategoryModel(
    image: "https://cdn.britannica.com/17/196817-159-9E487F15/vegetables.jpg",
    name: "Vegetables",
  ),
  CategoryModel(
    image: "https://healthnewshub.org/wp-content/uploads/2022/10/Fruit-e1664894335635.jpg",
    name: "Fruits",
  ),
  CategoryModel(
    image: "https://lambanhngon.com/news_pictures/mhm1710136013.jpg",
    name: "Bakery",
  ),
  CategoryModel(
    image: "https://static.prod.r53.tablethotels.com/media/ecs/global/michelin-articles/Spices/Lead.jpg",
    name: "Spices",
  ),
  CategoryModel(
    image: "https://ifanca.org/app/uploads/2022/06/Raw_Meat-AdobeStock_123479894-scaled.jpeg",
    name: "Meat",
  ),
];
