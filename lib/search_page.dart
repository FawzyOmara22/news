import 'package:flutter/material.dart';
import 'package:news/app_Theme.dart';

class SearchPage extends StatelessWidget {
  static const String routeName = '/searchpage';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
     
      body: SafeArea(
        child: Column(
             children: [
              Padding(
                padding: const EdgeInsets.all(16),
                child: TextFormField(
                  style: TextStyle(
                    color: AppTheme.white,
                    fontSize: 18,
                  ),
                  decoration: InputDecoration(
                    
                     enabledBorder: OutlineInputBorder(
                     borderSide: BorderSide(color: Colors.white, width: 1),
                     borderRadius: BorderRadius.circular(16),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.white, width: 1),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    hintText: 'Search ',hintStyle:Theme.of(context).textTheme.labelLarge!.copyWith(fontWeight: FontWeight.w500),
                    
                    prefixIcon: Icon(Icons.search,size: 24,color: AppTheme.white,),
                  ),
                ),
              ),
             
             
             ],
        ),
      ),
    );
  }
}