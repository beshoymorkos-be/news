import 'package:flutter/material.dart';
import 'package:news/models/sources.dart';
import 'package:news/tabs/list_tab.dart';
import 'package:news/tabs/tab_item.dart';

import '../news/news_tab.dart';
class SourceTab extends StatefulWidget {
  const SourceTab(
      this.sources,{super.key});
   final List <Sources> sources;

  @override
  State<SourceTab> createState() => _SourceTabState();
}

class _SourceTabState extends State<SourceTab> {
  int selectedIndex=0;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        DefaultTabController(
            length: widget.sources.length,

            child: TabBar(
                isScrollable: true,
                dividerColor: Colors.transparent,
                indicatorColor: Colors.transparent,
                tabAlignment: TabAlignment.start,
                onTap: (index){setState(() {
                  selectedIndex=index;
                });},
                tabs:widget.sources.map((source)=>TabItem(
                    isSelected: widget.sources.indexOf(source)==selectedIndex
                    , source: source.name ?? ''
                )).toList()
            )
        ),
        Expanded(
          child: ListTab(widget.sources[selectedIndex].id ?? ''),

        )
      ],
    );
  }
}
