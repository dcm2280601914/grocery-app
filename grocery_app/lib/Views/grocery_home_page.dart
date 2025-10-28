import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:grocery_app/Utils/constants.dart';
import 'package:grocery_app/Views/item_details_screen.dart';
import 'package:grocery_app/Views/see_all_product.dart';
import 'package:grocery_app/Widgets/cart_icon.dart';
import 'package:grocery_app/Widgets/grocery_items.dart';
import 'package:grocery_app/Widgets/my_search_bar.dart';

class GroceryHomePage extends StatefulWidget {
  const GroceryHomePage({super.key});

  @override
  State<GroceryHomePage> createState() => _GroceryHomePageState();
}

class _GroceryHomePageState extends State<GroceryHomePage> {
  String category = '';
  List<Map<String, dynamic>> groceryItems = [];
  List<Map<String, dynamic>> groceryCategory = [];
  bool isLoading = true;

  // request id to avoid race conditions when multiple requests overlap
  int _requestId = 0;

  @override
  void initState() {
    super.initState();
    fetchData();
  }

  // Fetch categories then items of first category
  Future<void> fetchData() async {
    setStateIfMounted(() => isLoading = true);
    await fetchCategory();
    if (groceryCategory.isNotEmpty) {
      final first = groceryCategory[0]["name"] as String? ?? '';
      if (first.isNotEmpty) {
        // use filterProductByCategory which manages isLoading and requestId
        await filterProductByCategory(first);
      }
    }
    setStateIfMounted(() => isLoading = false);
  }

  // Safe wrapper for setState that checks mounted
  void setStateIfMounted(VoidCallback fn) {
    if (!mounted) return;
    setState(fn);
  }

  Future<void> fetchCategory() async {
    try {
      final snapshot =
          await FirebaseFirestore.instance.collection("Category").get();

      // Convert docs to list of maps
      final categories =
          snapshot.docs.map((doc) => doc.data()).toList(growable: false);

      // only update state if widget still mounted
      setStateIfMounted(() {
        groceryCategory = List<Map<String, dynamic>>.from(categories);
      });
    } catch (e) {
      // handle/log error
      debugPrint('fetchCategory error: $e');
    }
  }

  // Filter products by category: uses requestId to ensure only latest result applied
  Future<void> filterProductByCategory(String selectedCategory) async {
    // increment request id for this request
    final int currentRequest = ++_requestId;

    // set loading state
    setStateIfMounted(() {
      isLoading = true;
    });

    try {
      final snapshot = await FirebaseFirestore.instance
          .collection("myAppCollection")
          .where('category', isEqualTo: selectedCategory)
          .get();

      // If a newer request has been made, ignore this result
      if (currentRequest != _requestId) return;

      final items =
          snapshot.docs.map((doc) => doc.data()).toList(growable: false);

      setStateIfMounted(() {
        category = selectedCategory;
        groceryItems = List<Map<String, dynamic>>.from(items);
      });
    } catch (e) {
      debugPrint('filterProductByCategory error: $e');
    } finally {
      // Only turn off loading if this is still the latest request
      if (currentRequest == _requestId) {
        setStateIfMounted(() => isLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: secondaryColor,
      body: SafeArea(
        child: Column(
          children: [
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 15),
              child: Row(
                children: [
                  Text.rich(
                    TextSpan(
                      style:
                          TextStyle(fontWeight: FontWeight.bold, fontSize: 23),
                      children: [
                        TextSpan(text: "Hello,"),
                        TextSpan(
                          text: "Smith\n",
                          style: TextStyle(color: primaryColor),
                        ),
                        TextSpan(
                          text: "What do you need",
                          style:
                              TextStyle(fontSize: 17, color: Colors.black38),
                        ),
                      ],
                    ),
                  ),
                  Spacer(),
                  CartIcon(),
                ],
              ),
            ),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
              child: Text(
                "Quality you can taste, freshness you can trust",
                style: TextStyle(
                  fontSize: 30,
                  color: Colors.black,
                  height: 1.2,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 15),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: MySearchBar(
                onSearch: (p) {},
              ),
            ),
            const SizedBox(height: 20),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 15),
                  child: Row(
                    children: [
                      Text(
                        "Category",
                        style: TextStyle(
                          fontSize: 23,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Spacer(),
                      Text(
                        "See All",
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.black38,
                        ),
                      ),
                      Icon(
                        Icons.keyboard_arrow_right,
                        color: Colors.black38,
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 15, top: 5),
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: List.generate(
                        groceryCategory.length,
                        (index) => Padding(
                          padding: const EdgeInsets.only(right: 10),
                          child: GestureDetector(
                            onTap: () {
                              final name = groceryCategory[index]['name'] as String? ?? '';
                              if (name.isNotEmpty) filterProductByCategory(name);
                            },
                            child: Container(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 5),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(
                                  width: category ==
                                          groceryCategory[index]['name']
                                      ? 2
                                      : 1,
                                  color: category ==
                                          groceryCategory[index]['name']
                                      ? primaryColor
                                      : Colors.black45,
                                ),
                              ),
                              child: Column(
                                children: [
                                  Container(
                                    height: 70,
                                    width: 70,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: primaryColor,
                                      image: DecorationImage(
                                        fit: BoxFit.cover,
                                        image: NetworkImage(
                                          groceryCategory[index]['image'],
                                        ),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 5),
                                  Text(
                                    groceryCategory[index]['name'],
                                    style: TextStyle(
                                      fontWeight: category ==
                                              groceryCategory[index]['name']
                                          ? FontWeight.bold
                                          : FontWeight.w500,
                                    ),
                                  ),
                                  const SizedBox(height: 10),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 15),
                  child: Row(
                    children: [
                      const Text(
                        "Find by Category",
                        style: TextStyle(
                          fontSize: 23,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const Spacer(),
                      GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const SeeAllProduct(),
                            ),
                          );
                        },
                        child: const Text(
                          "See All",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      const Icon(
                        Icons.keyboard_arrow_right,
                        color: Colors.black,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            // show loader if loading
            if (isLoading)
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 30),
                child: CircularProgressIndicator(),
              )
            else if (groceryItems.isEmpty)
              const Center(
                child: Padding(
                  padding: EdgeInsets.symmetric(vertical: 30),
                  child: Text(
                    "No producs available in this category",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              )
            else
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: List.generate(
                    groceryItems.length,
                    (index) {
                      return Padding(
                        padding: const EdgeInsets.only(
                          left: 15,
                          top: 15,
                          bottom: 15,
                        ),
                        child: GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => ItemDetailsScreen(
                                  grocery: groceryItems[index],
                                ),
                              ),
                            );
                          },
                          child: GroceryItems(
                            grocery: groceryItems[index],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
