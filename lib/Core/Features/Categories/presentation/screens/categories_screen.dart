import 'package:firstexamples/Core/Features/Categories/data/models/demo_data.dart';
import 'package:firstexamples/Core/Features/Categories/presentation/screens/category_details_screen.dart';
import 'package:firstexamples/Core/Features/Categories/presentation/widget/category_card.dart';
import 'package:flutter/material.dart';

class CategoriesScreen extends StatelessWidget {
  const CategoriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final categories = DemoCategories;
    return Scaffold(
      appBar: AppBar(
        title: const Text("Categories"),
        centerTitle: true,
      ),
      body: GridView.builder
        ( padding:const EdgeInsets.all(12),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing:10,
          mainAxisSpacing:10,
          childAspectRatio : 0.9),
        itemCount: categories.length,
        itemBuilder: (context,Index)
        {
          final category =categories[Index];
          return CategoryCard(
              ontap: ()
                {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (_)=>CategoryDetailsScreen(category:category))
                  );
                },
          category: category);
        }
        )
    );
  }
}
