import 'package:flutter/material.dart';
import 'package:news/widget/errors.dart';
import 'package:news/widget/lodding.dart';

import 'api_service.dart';
import 'app_theme.dart';
import 'news/news_tab.dart';

class SearchTab extends SearchDelegate{
  @override
  List<Widget>? buildActions(BuildContext context) {
   return [
       IconButton(onPressed: (){
         showResults(context);
       }, icon: Icon(Icons.search))
   ];
  }

  @override
  Widget? buildLeading(BuildContext context) {
   return  IconButton(
       onPressed: ()=>Navigator.of(context).pop(),
       icon: Icon(Icons.close));
  }

  @override
  Widget buildResults(BuildContext context) {
    if(query.isNotEmpty) {
      return FutureBuilder(
        future: ApiService.searchNews(query),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Lodding();
          } else if (snapshot.hasError || snapshot.data?.status != 'ok') {
            return const Errors();
          } else {
            final newsList = snapshot.data?.articles ?? [];
            return
              ListView.builder(
                itemBuilder: (_, index) => NewsTab(newsList[index]),
                itemCount: newsList.length,
              );
          }
        },
      );
    }else{
      return  SizedBox();
    }
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    if(query.isNotEmpty) {
     return FutureBuilder(
        future: ApiService.searchNews(query),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Lodding();
          } else if (snapshot.hasError || snapshot.data?.status != 'ok') {
            return const Errors();
          } else {
            final newsList = snapshot.data?.articles ?? [];
            return
              ListView.builder(
                itemBuilder: (_, index) => NewsTab(newsList[index]),
                itemCount: newsList.length,
              );
          }
        },
      );
    }else{
    return  SizedBox();
    }
  }
  @override
  ThemeData appBarTheme(BuildContext context) {
    // TODO: implement appBarTheme
    return ThemeData(appBarTheme: AppBarTheme(
        centerTitle: true,
        backgroundColor: AppTheme.primry,
        shape:RoundedRectangleBorder(borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(40),bottomRight: Radius.circular(40)
        )
        )
    )
    );

  }
}