import 'package:flutter/material.dart';
import 'package:grocery_app/Provider/Model/cart_model.dart';
import 'package:grocery_app/Provider/Model/cart_provider.dart';
import 'package:grocery_app/Utils/constants.dart';
import 'package:provider/provider.dart';

class CartItems extends StatelessWidget {
  final CartModel cart;
  const CartItems({super.key, required this.cart});

  @override
  Widget build(BuildContext context) {
    final cartProvider = Provider.of<CartProvider>(context);

    //  Đảm bảo không có null
    final grocery = cart.grocery ?? {};
    final imageUrl = grocery['image'] ?? 'https://via.placeholder.com/150';
    final name = grocery['name'] ?? 'Unknown Item';
    final price = grocery['price']?.toString() ?? '0.00';

    return Container(
      margin: const EdgeInsets.only(bottom: 13),
      child: Stack(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              // Ảnh sản phẩm
              Container(
                width: 85,
                height: 85,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  borderRadius: const BorderRadius.all(Radius.circular(15)),
                  image: DecorationImage(
                    fit: BoxFit.cover,
                    image: NetworkImage(imageUrl),
                  ),
                ),
              ),

              //  Thông tin sản phẩm
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(left: 10, right: 30),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Tên sản phẩm
                      Text(
                        name,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),

                      const SizedBox(height: 5),

                      // Giá sản phẩm
                      Row(
                        children: [
                          const Text(
                            "Price: ",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                              color: Colors.black,
                            ),
                          ),
                          Text(
                            "\$$price",
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: primaryColor,
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 10),

                      // Số lượng
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          const Text(
                            "Amount: ",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                              color: Colors.black,
                            ),
                          ),
                          GestureDetector(
                            onTap: () {
                              if (cart.quantity > 1) {
                                cartProvider.reduceQuantity(grocery);
                              }
                            },
                            child: const Icon(
                              Icons.remove_circle,
                              color: Colors.black45,
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 15),
                            child: Text(
                              cart.quantity.toString(),
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w500,
                                color: Colors.black,
                              ),
                            ),
                          ),
                          GestureDetector(
                            onTap: () {
                              cartProvider.addCart(grocery);
                            },
                            child: const Icon(
                              Icons.add_circle,
                              color: primaryColor,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),

          //  Nút xóa sản phẩm
          Positioned(
            right: 0,
            top: 5,
            child: GestureDetector(
              onTap: () {
                cartProvider.removeFromCart(grocery);
              },
              child: const Icon(
                Icons.cancel_rounded,
                size: 26,
                color: Colors.red,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
