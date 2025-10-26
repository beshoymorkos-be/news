import 'package:flutter/material.dart';
import 'package:news/api_service.dart';
import 'package:news/news/news_tab.dart';
import 'package:news/tabs/source_tab.dart';
import 'package:news/tabs/tab_item.dart';
import 'package:news/widget/lodding.dart';

import '../widget/errors.dart';

class CategroyDetils extends StatefulWidget {
  const CategroyDetils(
      this.categoryId,
      {super.key});
 final String categoryId;

  @override
  State<CategroyDetils> createState() => _CategroyDetilsState();
}

class _CategroyDetilsState extends State<CategroyDetils> {
  @override
  Widget build(BuildContext context) {
    return FutureBuilder(future: ApiService.getSource(widget.categoryId),
        builder: (context,snapshot){
      if(snapshot.connectionState==ConnectionState.waiting){
        return const Lodding();
      }else if(snapshot.hasError||snapshot.data?.status!='ok'){
        return const Errors();
      }else{
        final sources=snapshot.data?.sources??[];
        return SourceTab(sources);
      }

        }
    );
  }
}
