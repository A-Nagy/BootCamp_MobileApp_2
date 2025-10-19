import 'package:firstexamples/Core/Features/Categories/data/models/category_dto.dart';
import 'package:flutter/material.dart';

class CategoryDetailsScreen extends StatelessWidget {
  final CategoryDto category ;
  const CategoryDetailsScreen({super.key,required this.category});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(category.name)),
      body: Padding(padding:const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Image.asset(category.imageUrl),
          const SizedBox(height: 16),
          Text(category.name, style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 18)),
          const SizedBox(height: 16),
          Text(category.describtion, style: const TextStyle(fontSize: 16))])));
  }
}
