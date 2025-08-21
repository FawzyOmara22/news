import 'dart:ffi' as perfix;

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:news/app_Theme.dart';

class HomeDrawer extends StatelessWidget {
  VoidCallback onGoToHomeClicked;
  HomeDrawer({required this.onGoToHomeClicked});

  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    Size screenSize = MediaQuery.sizeOf(context);
    return Container(
      color: AppTheme.black,
      width: screenSize.width * 0.7,
      child: Column(
        children: [
          Container(
            alignment: Alignment.center,
            height: screenSize.width * 0.35,
            width: double.infinity,
            decoration: BoxDecoration(color: AppTheme.white),
            child: Text(
              'News App',
              style: textTheme.titleLarge!.copyWith(
                fontWeight: FontWeight.bold,
                color: AppTheme.black,
              ),
            ),
          ),
          Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(16),
                child: GestureDetector(
                  onTap: () {
                    onGoToHomeClicked();
                    Navigator.of(context).pop();
                  },
                  child: Row(
                    children: [
                      SvgPicture.asset('assets/icons/Home icon.svg'),
                      SizedBox(width: 8),
                      Text('Go To Home', style: textTheme.labelLarge),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
