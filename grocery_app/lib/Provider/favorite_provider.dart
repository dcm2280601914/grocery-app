// ignore_for_file: avoid_print

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class FavoriteProvider with ChangeNotifier {
  List<String> _favoriteIds = [];
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  List<String> get favorites => _favoriteIds;

  FavoriteProvider() {
    loadFavorites();
  }

  /// Toggle favorite — cho phép truyền cả productId hoặc Map
  void toggleFavorite(dynamic product) async {
    String? productId;

    // ✅ Nếu truyền vào là Map
    if (product is Map<String, dynamic>) {
      productId = product['id'];
    }
    // ✅ Nếu truyền vào là String (productId)
    else if (product is String) {
      productId = product;
    }

    if (productId == null || productId.isEmpty) return;

    if (_favoriteIds.contains(productId)) {
      _favoriteIds.remove(productId);
      await _removeFavorite(productId);
    } else {
      _favoriteIds.add(productId);
      await _addFavorite(productId);
    }

    notifyListeners();
  }

  /// Kiểm tra xem sản phẩm có trong danh sách yêu thích không
  bool isExist(Map<String, dynamic> product) {
    final productId = product['id'];
    if (productId == null || productId is! String) {
      return false;
    }
    return _favoriteIds.contains(productId);
  }

  /// Thêm sản phẩm yêu thích vào Firestore
  Future<void> _addFavorite(String productId) async {
    try {
      await _firestore.collection("userFavorite").doc(productId).set({
        'isFavorite': true,
        'productId': productId,
      });
    } catch (e) {
      print("Error adding favorite: $e");
    }
  }

  /// Xóa sản phẩm yêu thích khỏi Firestore
  Future<void> _removeFavorite(String productId) async {
    try {
      await _firestore.collection("userFavorite").doc(productId).delete();
    } catch (e) {
      print("Error removing favorite: $e");
    }
  }

  /// Tải danh sách yêu thích từ Firestore
  Future<void> loadFavorites() async {
    try {
      QuerySnapshot snapshot =
          await _firestore.collection("userFavorite").get();
      _favoriteIds = snapshot.docs.map((doc) => doc.id).toList();
    } catch (e) {
      _favoriteIds = [];
      print("Error loading favorites: $e");
    }
    notifyListeners();
  }

  /// Hàm tiện lợi để lấy provider từ context
  static FavoriteProvider of(BuildContext context, {bool listen = true}) {
    return Provider.of<FavoriteProvider>(
      context,
      listen: listen,
    );
  }
}
