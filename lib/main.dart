import'package:flutter/material.dart';
import 'package:news/app_Theme.dart';
import 'package:news/home_screen.dart';

void main(){
  runApp(News());
}
class News extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
     
     return MaterialApp(
      debugShowCheckedModeBanner: false,
      routes:{
         HomeScreen.routeName:(_)=>HomeScreen(),  
      },
      initialRoute:HomeScreen.routeName ,
      theme:AppTheme.lightTheme ,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.dark,
     );
  
  }

}