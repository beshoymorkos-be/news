import 'package:flutter/material.dart';
import 'package:news/categroy/category_grid.dart';
import 'package:news/categroy/category_model.dart';
import 'package:news/categroy/categroy_detils.dart';
import 'package:news/drower/drower_tab.dart';
import 'package:news/search_tab.dart';
import 'package:news/settings_tab.dart';
import 'app_theme.dart';
class HomeScreen extends StatefulWidget {
  static const String routeName = '/';
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Container(
        decoration: BoxDecoration(
            color: AppTheme.white,
            image: DecorationImage(
                image: AssetImage('assets/images/pattern.png',)
            )
        ),
        child: Scaffold(backgroundColor: Colors.transparent,
          appBar: AppBar(
          title: Text('News App',
            style: Theme.of(context).textTheme.titleLarge,

          ),
          actions: [
            IconButton(onPressed: ()=>showSearch(context: context,
                delegate:SearchTab() ),
                icon: Icon(Icons.search,
                  size: 40,color: AppTheme.white,))
          ],

        ),

          body:selectedModel!=null?CategroyDetils(selectedModel!.id):
          selctedItem==DrowerItem.catrgory?  CategoryGrid(
            selectdGrid: onSelectdModel,):const SettingsTab(),
          drawer: DrowerTab(onSelected: onDrowerItem,),
        )
    );
  }

  DrowerItem selctedItem=DrowerItem.catrgory;
  CategoryModel?selectedModel;
  void onSelectdModel(CategoryModel selcted){
    selectedModel=selcted;
    setState(() {

    });
  }

  void onDrowerItem(DrowerItem drowerItem){
    selctedItem=drowerItem;
    selectedModel=null;
    setState(() {

    });
    Navigator.of(context).pop();
  }
}
