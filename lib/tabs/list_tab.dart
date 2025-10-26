import 'package:flutter/material.dart';
import 'package:news/api_service.dart';
import 'package:news/widget/errors.dart';
import 'package:news/widget/lodding.dart';

import '../news/news_tab.dart';

class ListTab extends StatelessWidget {
  const ListTab(this.sourceId,
      {super.key});
   final String sourceId;
  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
    future: ApiService.getNews(sourceId),
        builder:(context, snapshot) {
      if(snapshot.connectionState==ConnectionState.waiting){
        return const Lodding();
      }else if(snapshot.hasError || snapshot.data?.status != 'ok'){
        return const Errors();
      }else{
        final newsList=snapshot.data?.articles??[];
        return
          ListView.builder(itemBuilder: (_,index)=>NewsTab(newsList[index]),
            itemCount: newsList.length,
          );
      }
        },
    );
  }
}
