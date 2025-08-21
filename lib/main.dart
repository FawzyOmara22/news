import 'package:flutter/material.dart';
import 'package:news/app_Theme.dart';
import 'package:news/home_screen.dart';
import 'package:news/new_page.dart';
import 'package:news/search_page.dart';


void main() {
  runApp(News_app());
}

class News_app extends StatelessWidget {
 

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      routes: {
        HomeScreen.routeName: (_) => HomeScreen(),
        NewPage.routeName: (_) => NewPage(),
        SearchPage.routeName: (_) => SearchPage(),
        },
      initialRoute: HomeScreen.routeName,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.dark,
    );
  }
}
