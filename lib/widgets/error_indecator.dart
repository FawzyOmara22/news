import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class ErrorIndecator extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        'Something went wrong',
        style: Theme.of(context).textTheme.titleSmall,
      ),
    );
  }
}
