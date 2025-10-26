import 'package:flutter/material.dart';

import '../app_theme.dart';
class TabItem extends StatelessWidget {
  const TabItem({super.key,
  required this.isSelected,required this.source});
final String source;
 final bool isSelected;
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(8),
       padding: EdgeInsets.symmetric(horizontal: 16,vertical: 6),
       decoration: BoxDecoration(
         color: isSelected?AppTheme.primry:Colors.transparent,
         borderRadius: BorderRadius.circular(25),
        border: Border.all(color: AppTheme.primry,width: 2),
       ),
      child: Text(source,
        style: isSelected?Theme.of(context).textTheme.titleSmall?.copyWith(
          color: AppTheme.white
        ):Theme.of(context).textTheme.titleSmall,),
    );
  }
}
