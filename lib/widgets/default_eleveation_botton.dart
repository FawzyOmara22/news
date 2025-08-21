import 'package:flutter/material.dart';

class DefaultElevationButton extends StatelessWidget {  

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
     child: Text('View Full Articel',
     style: Theme.of(context).textTheme.titleMedium,
     ),

      onPressed: (){
        Navigator.of(context).pop();
      },
      style: ElevatedButton.styleFrom(
        fixedSize: Size(MediaQuery.of(context).size.width*1, MediaQuery.of(context).size.height * 0.06),
      ),
      
      );
      
  }
}