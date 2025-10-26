import 'package:flutter/material.dart';
import 'package:news/categroy/category_model.dart';

import '../app_theme.dart';

class CategoryItems extends StatelessWidget {
  const CategoryItems({super.key,
    required this.index,required this.category});
final int index;
final CategoryModel category;
  @override
  Widget build(BuildContext context) {
    return Container(height: MediaQuery.of(context).size.height*0.1,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(25),
          topRight: Radius.circular(25),
          bottomRight: Radius.circular(index.isEven?0:25),
          bottomLeft: Radius.circular(index.isEven?25:0),
        ),
          color: category.color,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset('assets/images/${category.imageName}',
          height: MediaQuery.of(context).size.height*0.12),
          Text(category.name,
            style: Theme.of(context).textTheme.titleLarge,),
        ],
      ),
    );
  }
}
