import 'package:flutter/material.dart';
import 'package:news/models/articals.dart';
import 'package:news/news_ditels.dart';
import 'package:timeago/timeago.dart' as timeago;
import '../app_theme.dart';

class NewsTab extends StatelessWidget {
  const NewsTab(this.articles,
      {super.key});
 final Articles articles;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: (){
        Navigator.of(context).pushNamed(NewsDitels.routeName,
        arguments:articles );
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 24,vertical: 8),
        child:
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(5),
              child: Image.network(articles.urlToImage ??
                  'https://upload.wikimedia.org/wikipedia/commons/1/14/No_Image_Available.jpg',
              height: MediaQuery.of(context).size.height*0.25,
                width: double.infinity,
                fit: BoxFit.fill,
              ),
            ),
             const SizedBox(height: 4,),
            Text(articles.source?.name??'',
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                  color: AppTheme.grey,fontSize: 10),
            ),
           const SizedBox(height: 4,),
            Text(articles.title??'',
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                  color: Colors.black,fontSize: 13),
            ),
            Align(

              alignment: AlignmentDirectional.centerEnd,
              child: Text(timeago.format(
                DateTime.tryParse(
                    articles.publishedAt ?? '')?.toLocal() ?? DateTime.now(),locale: 'en'),
                style: Theme.of(context).textTheme.titleSmall?.copyWith(
      color: AppTheme.grey,fontSize: 10,),
            )
            )
          ],
        ),
      ),
    );
  }
}
