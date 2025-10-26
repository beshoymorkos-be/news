
import 'package:flutter/material.dart';
import 'package:news/app_theme.dart';
import 'package:news/categroy/category_items.dart';
import 'package:news/categroy/category_model.dart';

class CategoryGrid extends StatelessWidget {
  const CategoryGrid({super.key,
  required this.selectdGrid});
final void Function (CategoryModel)selectdGrid;

  @override
  Widget build(BuildContext context) {
    List<CategoryModel> categoris=[
      CategoryModel(color:AppTheme.red ,
          id: 'sports',
          name: 'sport',
          imageName: 'sports.png'),
      CategoryModel(color:AppTheme.navy ,
          id: 'business',
          name: 'bussiness',
          imageName: 'bussines.png'),
      CategoryModel(color:AppTheme.blu ,
          id: 'entertainment',
          name: 'entertainment',
          imageName: 'environment.png'),
      CategoryModel(color:AppTheme.ban ,
          id: 'health',
          name: 'health',
          imageName: 'health.png'),
      CategoryModel(color:AppTheme.blue ,
          id: 'general',
          name: 'general',
          imageName: 'Politics.png'),
      CategoryModel(color:AppTheme.yellow ,
          id: 'science',
          name: 'science',
          imageName: 'science.png'),
    ];
    return Container(
      padding: EdgeInsets.all(20),
      //height: MediaQuery.of(context).size.height*0.8,
      child: Column(crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          Text('Pick your category of interest',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                color: Colors.black),),
          SizedBox(height: 20,),
          Expanded(
            child: GridView.builder(
                gridDelegate:SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2,
                crossAxisSpacing: 20,mainAxisSpacing: 20) ,
                itemBuilder:(_,index) { return GestureDetector(
                  onTap: (){
                    selectdGrid(categoris[index]);
                  },
                  child: CategoryItems(index: index,
                    category: categoris[index],
                  )
                );
                },
              itemCount: categoris.length,
            ),
          )
        ],
      ),
    );
  }
}
