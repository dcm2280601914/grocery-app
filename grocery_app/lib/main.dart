import 'package:flutter/material.dart';
import 'package:grocery_app/Model/category_model.dart';
import 'package:grocery_app/Model/grocery_model.dart';
import 'package:grocery_app/Provider/Model/cart_provider.dart';
import 'package:grocery_app/Provider/favorite_provider.dart';
import 'package:grocery_app/Views/grocery_app_main_screen.dart';
import 'package:grocery_app/Widgets/firebase_options.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:provider/provider.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: UploadData(),
    );
    // return MultiProvider(
    //   providers: [
    //   // for favorite provider
    //     ChangeNotifierProvider(create: (_)=> FavoriteProvider()),
    //   // for cart provider
    //     ChangeNotifierProvider(create: (_)=> CartProvider()),
    // ],
    //   child: const MaterialApp(
    //     debugShowCheckedModeBanner: false,
    //     home: UploadData(), //GroceryAppMainScreen(),
    //   ),
    // );
  }
}


class UploadData extends StatelessWidget {
  const UploadData({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: Center(
          child: ElevatedButton(
            onPressed: () {
                uploadDataToFirestore();
               //uploadCategoryDataToFirestore();
            },
            child: const Text("Upload Data"),
          ),
        ),
      ),
    );
  }
}
