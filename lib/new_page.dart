import 'package:flutter/material.dart';
import 'package:news/app_Theme.dart';
import 'package:news/widgets/default_eleveation_botton.dart';

class NewPage extends StatelessWidget {
  static const String routeName = '/newpage';
  

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:Colors.blueAccent,
       body:  Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ElevatedButton(
            onPressed: (){
              showModalBottomSheet(
                backgroundColor: Colors.transparent,
                context: context,
                builder: (context) {
                  return Container(
                    margin: EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.all(Radius.circular(16)),
                      color: Colors.white,
                    ),
                    padding: EdgeInsets.all(8),
                    height: MediaQuery.sizeOf(context).height * 0.5,
                    
                    child: Center(
                      child:Column(
                        children: [
                         Image.asset('assets/images/rectangle2.png',
                         width: double.infinity,
                         height: MediaQuery.sizeOf(context).height * 0.3,
                         fit: BoxFit.fill,),
                         Text('A 40-year-old man has fallen approximately 200 feet to his death while canyoneering with three others at Zion National Park in Utah, authorities confirmed.\r\nThe incident occurred on Saturday when the…\n [+1529 chars]',
                         style: Theme.of(context).textTheme.titleSmall!.copyWith(color: AppTheme.black),),
                         Spacer(),
                          DefaultElevationButton(),
                        ],
                      ),
                    ),
                  );
                },
              );
            }, 
            child: Text('Button 1'),
            
            )
        ],
      ),
    );
  }
}