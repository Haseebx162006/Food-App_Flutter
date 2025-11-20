import 'package:flutter/material.dart';

class CategoryIcon extends StatelessWidget {
  final String image;
  final bool selected;

  const CategoryIcon({super.key, required this.image, required this.selected});

  @override
  Widget build(BuildContext context) {
    return Material(
      elevation: 5,
      borderRadius: BorderRadius.circular(10),
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: selected ? Colors.black : Colors.white,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Image.asset(
          image,
          height: 50,
          width: 50,
          color: selected ? Colors.white : Colors.black,
        ),
      ),
    );
  }
}
