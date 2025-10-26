
import 'package:flutter/material.dart';
import 'package:news/app_theme.dart';
class DrowerTab extends StatelessWidget {
  const DrowerTab({super.key,
  required this.onSelected});
  final void Function (DrowerItem)onSelected;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: MediaQuery.of(context).size.width*0.7,
      child: Column(children: [
        Container(
          width: double.infinity,
alignment: Alignment.center,
          color: AppTheme.primry,
          height: MediaQuery.of(context).size.height*0.2,
          child: Text('News App',
            style: Theme.of(context).textTheme.titleLarge,
          ),
        ),
        Expanded(
          child: Container(
            padding: EdgeInsets.all(20),
            width: double.infinity,
            color: Colors.white,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                GestureDetector(
                  onTap: (){
                   onSelected(DrowerItem.catrgory);
                  },
                  child: Row(
                    children: [
                      Icon(Icons.list),
                      SizedBox(width: 10,),
                      Text('Category',
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            color: Colors.black
                        ),),
                    ],
                  ),
                ),
                SizedBox(height: 10,),
                GestureDetector(
                  onTap: (){
                    onSelected(DrowerItem.settings);
                  },
                  child: Row(
                    children: [
                    Icon(Icons.settings_outlined),
                      SizedBox(width: 10,),
                      Text('Settings',
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            color: Colors.black
                        ),)
                    ],
                  ),
                ),

              ],

            ),
          ),
        )
      ],),
    );
  }
}
enum DrowerItem{
  catrgory,
  settings;
}

