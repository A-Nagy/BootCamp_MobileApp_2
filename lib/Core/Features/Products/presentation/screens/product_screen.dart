// lib/features/products/presentation/screens/products_screen.dart

import 'package:firstexamples/Core/Features/Products/data/model/product_Dto.dart';
import 'package:firstexamples/Core/Features/Products/presentation/screens/product_Details.dart';
import 'package:firstexamples/Core/Features/Products/presentation/widgets/Product_card.dart';
import 'package:flutter/material.dart';
import '../../data/services/products_api.dart';

class ProductsScreen extends StatefulWidget {


  const ProductsScreen({Key? key }) : super(key: key);

  @override
  State<ProductsScreen> createState() => _ProductsScreenState();
}

class _ProductsScreenState extends State<ProductsScreen> {
  late Future<List<ProductDto>> _futureProducts;

  @override
  void initState() {
    super.initState();
    // عند تهيئة الواجهة نبدأ جلب المنتجات من API
    _futureProducts = ProductsApi.fetchAllProducts();
  }

  // دالة لإعادة تحميل البيانات (مثلاً عند السحب أو الضغط على زر)
  void _reload() {
    setState(() {
      _futureProducts = ProductsApi.fetchAllProducts();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Products'),
        actions: [
          IconButton(onPressed: _reload, icon: const Icon(Icons.refresh)),
        ],
      ),
      body: FutureBuilder(
        future: _futureProducts,
        builder: (context, snapshot) {
          // حالة التحميل
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          // حالة الخطأ
          if (snapshot.hasError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(mainAxisSize: MainAxisSize.min, children: [
                  Icon(Icons.error_outline, size: 48, color: Colors.red.shade400),
                  const SizedBox(height: 12),
                  Text('Error: ${snapshot.error}', textAlign: TextAlign.center),
                  const SizedBox(height: 12),
                  ElevatedButton.icon(icon: const Icon(Icons.refresh), label: const Text('Retry'), onPressed: _reload),
                ]),
              ),
            );
          }

          // حالة نجاح التحميل
          final products = snapshot.data ?? [];
          if (products.isEmpty) {
            return const Center(child: Text('No products available.'));
          }

          // نعرض القائمة (يمكن تعديلها إلى GridView إذا أردت بطاقات شبكية)
          return ListView.separated(
            padding: const EdgeInsets.all(8),
            itemCount: products.length,
            separatorBuilder: (_, __) => const SizedBox(height: 8),
            itemBuilder: (context, index) {
              final p = products[index];
              return ProductCard(product:p ,onTap:(){
                Navigator.push(context,MaterialPageRoute(builder: (_)=>ProductDetailsScreen(product: p)));
              }  );
            },
          );
        },
      ),
    );
  }
}