import 'package:flutter/material.dart';
import 'package:news/models/category_model.dart';

class CategoryItem extends StatelessWidget {
  //very important

  CategoryItem(this.category);
  CategoryModel category;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(24),
      child: Image.asset(
        'assets/images/${category.imageName}.png',
        width: double.infinity,
        height: MediaQuery.sizeOf(context).height * 0.25,
        fit: BoxFit.fill,
      ),
    );
  }
}
