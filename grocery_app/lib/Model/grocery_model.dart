import 'dart:math';
import 'package:cloud_firestore/cloud_firestore.dart';

Future<void> uploadDataToFirestore() async {
  final CollectionReference ref =
      FirebaseFirestore.instance.collection("myAppCollection");

  for (final GroceryModel item in groceries) {
    // Generate a unique ID for each item
    final String id =
        DateTime.now().toIso8601String() + Random().nextInt(1000).toString();

    // Assign the unique ID to the item
    final GroceryModel itemWithId = GroceryModel(
      id: id, // Assign the unique ID
      image: item.image,
      name: item.name,
      price: item.price,
      rating: item.rating,
      description: item.description,
      category: item.category,
    );

    // Upload the item to Firestore
    await ref.doc(id).set(itemWithId.toMap());
  }
}

final docRef =
    FirebaseFirestore.instance.collection('groceries').doc();

class GroceryModel {
  String id;
  String image;
  String name;
  dynamic price;
  dynamic rating;
  String description;
  String category;

  GroceryModel({
    required this.id,
    required this.image,
    required this.name,
    required this.price,
    required this.rating,
    required this.description,
    required this.category,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'image': image,
      'name': name,
      'price': price,
      'rating': rating,
      'description': description,
      'category': category,
    };
  }
}

List<GroceryModel> groceries = [
  // 🍎 FRUITS
  GroceryModel(
    id: '',
    image:
        "https://upload.wikimedia.org/wikipedia/commons/1/15/Red_Apple.jpg",
    name: "Red Apple",
    price: "1.49",
    rating: 4.7,
    description:
        "Fresh, juicy red apples rich in vitamins and antioxidants.",
    category: "Fruits",
  ),
  GroceryModel(
    id: '',
    image:
        "https://upload.wikimedia.org/wikipedia/commons/c/c4/Orange-Fruit-Pieces.jpg",
    name: "Orange",
    price: "1.29",
    rating: 4.6,
    description: "Sweet and tangy oranges packed with vitamin C.",
    category: "Fruits",
  ),

  // 🥬 VEGETABLES
  GroceryModel(
    id: '',
    image:
        "https://cdn.britannica.com/25/78225-050-1781F6B7/broccoli-florets.jpg",
    name: "Broccoli",
    price: "2.99",
    rating: 4.8,
    description:
        "Fresh green broccoli, great source of fiber and vitamins.",
    category: "Vegetables",
  ),
  GroceryModel(
    id: '',
    image:
        "https://cdn.britannica.com/16/187216-050-CB57A09B/tomatoes-tomato-plant-Fruit-vegetable.jpg",
    name: "Tomato",
    price: "1.99",
    rating: 4.5,
    description:
        "Bright red tomatoes, perfect for salads and cooking.",
    category: "Vegetables",
  ),

  // 🍞 BAKERY
  GroceryModel(
    id: '',
    image:
        "https://inthewildheartkitchen.com/wp-content/uploads/2023/12/PXL_20231213_165636074.PORTRAIT.jpg",
    name: "Whole Wheat Bread",
    price: "2.49",
    rating: 4.6,
    description:
        "Soft, freshly baked whole wheat bread made with natural ingredients. No preservatives.",
    category: "Bakery",
  ),
  GroceryModel(
    id: '',
    image:
        "https://www.cookwithkushi.com/wp-content/uploads/2021/09/IMG_0243l.jpg",
    name: "Butter Croissant",
    price: "2.99",
    rating: 4.9,
    description:
        "Flaky and buttery croissant baked to perfection. Perfect for breakfast.",
    category: "Bakery",
  ),

  // 🥩 MEAT
  GroceryModel(
    id: '',
    image:
        "https://i.pinimg.com/736x/42/f5/74/42f57480360e2bd7f89f632c381fbbfc.jpg",
    name: "Fresh Beef",
    price: "8.99",
    rating: 4.8,
    description: "Premium quality beef cut, rich in protein.",
    category: "Meat",
  ),
  GroceryModel(
    id: '',
    image:
        "https://assets.tendercuts.in/product/C/H/594e4559-f6b7-417d-9aac-d0643b5711d3.jpg",
    name: "Chicken Breast",
    price: "6.49",
    rating: 4.7,
    description:
        "Fresh, skinless chicken breast, perfect for healthy meals.",
    category: "Meat",
  ),

  // 🌶️ SPICES
  GroceryModel(
    id: '',
    image:
        "https://m.media-amazon.com/images/I/61eGon26JNL._UF894,1000_QL80_.jpg",
    name: "Mixed Spices Pack",
    price: "3.49",
    rating: 4.5,
    description:
        "A flavorful mix of natural spices — perfect for cooking.",
    category: "Spices",
  ),
  GroceryModel(
    id: '',
    image:
        "https://madagascar-market.com/wp-content/uploads/2018/03/black-pepper.jpg",
    name: "Black Pepper",
    price: "1.99",
    rating: 4.6,
    description:
        "Premium ground black pepper, enhances any dish flavor.",
    category: "Spices",
  ),
];