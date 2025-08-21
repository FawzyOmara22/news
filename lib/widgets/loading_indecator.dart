import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:news/app_Theme.dart';

class LoadingIndecator extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(child: CircularProgressIndicator(color: AppTheme.white));
  }
}
