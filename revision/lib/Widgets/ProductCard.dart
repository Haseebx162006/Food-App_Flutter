import 'package:flutter/material.dart';
import 'package:revision/Widgets/Wideget_Support.dart';

class ProductCard extends StatelessWidget {
  final String image;
  final String title;
  final String description;
  final String price;

  const ProductCard({
    super.key,
    required this.image,
    required this.title,
    required this.description,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      child: Container(
        width: 200,
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 10)
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.asset(image, height: 150, fit: BoxFit.contain),
            const SizedBox(height: 8),
            Text(title, style: AppWidget.bold().copyWith(fontSize: 16)),
            const SizedBox(height: 4),
            Text(description, style: AppWidget.light().copyWith(fontSize: 12)),
            const SizedBox(height: 6),
            Text("\$ $price", style: AppWidget.semiBold().copyWith(fontSize: 16)),
          ],
        ),
      ),
    );
  }
}
