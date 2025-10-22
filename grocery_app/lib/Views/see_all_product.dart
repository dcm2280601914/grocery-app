// ignore_for_file: avoid_print

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:grocery_app/Utils/constants.dart';
import 'package:grocery_app/Views/item_details_screen.dart';
import 'package:grocery_app/Widgets/cart_icon.dart';
import 'package:grocery_app/Widgets/grocery_items.dart';
import 'package:grocery_app/Widgets/my_search_bar.dart';

class SeeAllProduct extends StatefulWidget {
  const SeeAllProduct({super.key});


  @override
  State<StatefulWidget> createState() => _SeeAllProductState(); 
  }
  
  class _SeeAllProductState extends State<SeeAllProduct> {
    List<Map<String,dynamic>> groceryItems = [];
    List<Map<String,dynamic>> filterItems = [];
    bool isLoading = true;
    @override
    void initState(){
      super.initState();
      fetchAllProduct();
    }
  Future<void> fetchAllProduct() async {
    setState(() {
      isLoading = true;
    });
     try {
      QuerySnapshot<Map<String,dynamic>> snapshot = await FirebaseFirestore.instance.collection("myAppCpollection").get();
      setState(() {
        groceryItems = snapshot.docs.map((docs) => docs.data()).toList();
        //initialize filtered items with all items
        filterItems = groceryItems;
        isLoading = false;
      });
    } catch (e) {
      print(e.toString());
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }
  //method to filter items based on search query
  void searchfilterItems(String query){
    if ( query.isEmpty){
      setState(() {
        filterItems = groceryItems;// show all items if query is empty
      });
    }else {
      setState(() {
        filterItems = groceryItems.where((item) {
          return item ['name']
            .toString()
            .toLowerCase()
            .contains(query.toLowerCase());
        }).toList(); //filter items based on query
      });
    }
  }

    @override
    Widget build(BuildContext context){
      return  Scaffold(
        backgroundColor: secondaryColor,
        appBar: AppBar(
          backgroundColor: secondaryColor,
          elevation: 0,
          centerTitle: true,
  
          title: const Text(
            "All Grocery Product",
            style: TextStyle(
              color: Colors.black,
            ),
          ),
          actions: [
            IconButton(
              onPressed:() {},
              icon: const CartIcon(),
            ),
            const SizedBox(width: 15),
          ],
        ),
        body: isLoading
            ? const Center(
              child: CircularProgressIndicator(),
            )
          :SingleChildScrollView(
            child: SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(15),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    MySearchBar(onSearch: searchfilterItems),
                    const SizedBox(height: 10),
                    SizedBox(
                      height: 720,
                      width: double.maxFinite,
                      child: GridView.builder(
                        itemCount: filterItems.length,
                        gridDelegate: 
                            const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              crossAxisSpacing: 15,
                              mainAxisSpacing: 15,
                              childAspectRatio: 0.662,
                            ),
                            itemBuilder: (context,index) {
                              return GestureDetector(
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
                                  
                                  grocery: filterItems[index],
                                ),
                              );
                            }
                        ),
                    )
                  ],
                ),
              ),
            ),
          ),
      );
    }
  }