import 'package:firstexamples/Core/Features/Auth/splashScreen.dart';
import 'package:firstexamples/Core/Features/Categories/presentation/screens/categories_screen.dart';
import 'package:firstexamples/Core/Features/Products/presentation/screens/product_Details.dart';
import 'package:firstexamples/Core/Features/Products/presentation/screens/product_screen.dart';
import 'package:flutter/material.dart';
 void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Demo App',
      theme: ThemeData(primarySwatch: Colors.blue),
     // home: const Splashscreen(),
      initialRoute: "products",
      routes: {
        "products":(_)=>const ProductsScreen(),
//"productsDetails":(_)=>const ProductDetailsScreen(p),
        "categoryHome":(_)=> const CategoriesScreen(),

      },
    );
  }
}
