// lib/features/products/presentation/widgets/product_card.dart

import 'package:firstexamples/Core/Features/Products/data/model/product_Dto.dart';
import 'package:flutter/material.dart';

class ProductCard extends StatelessWidget {
  final ProductDto product;
//  final VoidCallback onTap;
  const ProductCard({Key? key, required this.product }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      clipBehavior: Clip.antiAlias,
      child: InkWell(

        child: Row(
          children: [
             Container(
              width: 120,
              height: 120,
              color: Colors.grey.shade200,
              child: product.thumbnail.isNotEmpty
                  ? Image.network(
                product.thumbnail,
                fit: BoxFit.cover,
                 loadingBuilder: (context, child, progress) {
                  if (progress == null) return child;
                  return const Center(child: CircularProgressIndicator());
                },
                 errorBuilder: (context, error, stackTrace) => const Icon(Icons.broken_image, size: 48),
              )
                  : const Icon(Icons.image, size: 48),
            ),

             Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(product.title, maxLines: 2, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                    const SizedBox(height: 6),
                    Text(product.description, maxLines: 2, overflow: TextOverflow.ellipsis, style: TextStyle(color: Colors.grey.shade700)),
                    const Spacer(),
                    Text('\$${product.price.toString()}', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.green)),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
