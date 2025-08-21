import 'package:flutter/material.dart';
import 'package:news/categories/categories_view.dart';
import 'package:news/drawer/home_drawer.dart';
import 'package:news/news/news_view.dart';
import 'package:news/models/category_model.dart';
import 'package:news/categories/category_item.dart';
import 'package:news/search_page.dart';

class HomeScreen extends StatefulWidget {
  static const String routeName = '/homescreen';

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  CategoryModel? selectedCategory;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          IconButton(
            icon: Icon(Icons.search,size: 24,),
            onPressed: () {
              Navigator.of(context).pushNamed(SearchPage.routeName);
            },
          ),
        ],
        title: Text(selectedCategory == null ? 'Home' : selectedCategory!.name),
      ),
      drawer: HomeDrawer(onGoToHomeClicked: resetSelectedCategory),
      body:
          selectedCategory == null
              ? CategoriesView(onCategorySelected: onCategorySelected)
              : NewsView(categoryId: selectedCategory!.id),
    );
  }

  void onCategorySelected(CategoryModel category) {
    selectedCategory = category;
    setState(() {});
  }

  void resetSelectedCategory() {
    if (selectedCategory == null) return;
    selectedCategory = null;
    setState(() {});
  }
}

//selectedCategory == null?'Home' : selectedCategory!.name
//categoryId: selectedCategory!.id,
/*  body:selectedCategory==null
        ?CategoriesView(onCategorySelected: onCategorySelected,)
        :NewsView(),*/
