import 'package:flutter/material.dart';
import 'package:news/models/articals.dart';
import 'package:timeago/timeago.dart' as timeago;
import 'app_theme.dart';
import 'package:url_launcher/url_launcher.dart';
class NewsDitels extends StatelessWidget {
  const NewsDitels({super.key});
static const String routeName='newsditels';
  @override
  Widget build(BuildContext context) {
   final articles= ModalRoute.of(context)!.settings.arguments as Articles;
    return Scaffold(backgroundColor: AppTheme.white,
      appBar: AppBar(title: Text('News App',
      style: Theme.of(context).textTheme.titleLarge,),),

    body: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        children: [
      Container(
      padding: const EdgeInsets.symmetric(vertical: 8),
        child:
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 20,),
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
          SizedBox(height: 20,),
          Text(articles.content??''),
          SizedBox(height: 20,),
          InkWell(
            onTap: (){
              _launchUrl(articles.url??'');
            },

            child: Row(mainAxisAlignment: MainAxisAlignment.end,
              children: [
              Text('View Full Article'),
                SizedBox(width: 5,),
                Icon(Icons.arrow_right)
            ],),
          )
        ],

      ),
    ),);
  }
  Future<void> _launchUrl(String url) async {
       Uri uri=Uri.parse(url);
    if (!await launchUrl(uri)) {
      throw Exception('Could not launch $uri');
    }
  }
}
