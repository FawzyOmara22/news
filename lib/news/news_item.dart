import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:news/app_Theme.dart';
import 'package:news/main.dart';
import 'package:news/models/news_response/news.dart';
import 'package:news/models/news_response/news_response.dart';
import 'package:timeago/timeago.dart' as timeago;

class NewsItem extends StatelessWidget {
  News news;
  NewsItem(this.news);
  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
 
    return Container(
      //margin: EdgeInsets.only(top: 15),
      padding: EdgeInsets.all(8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.white),
      ),
      child: Column(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.network(
             news.urlToImage ??
              'https://www.google.com/url?sa=i&url=https%3A%2F%2Fwww.dreamstime.com%2Fno-image-available-icon-flat-vector-no-image-available-icon-flat-vector-illustration-image132482953&psig=AOvVaw2s1WGy_YRtr5sW5ZSvYApN&ust=1755697343767000&source=images&cd=vfe&opi=89978449&ved=0CBUQjRxqFwoTCNic87aAl48DFQAAAAAdAAAAABAE' ,
              height: MediaQuery.sizeOf(context).height * 0.25,
              width: double.infinity,
              fit: BoxFit.fill,
            ),
          ),
          SizedBox(height: 10),
          Text(
            news.title!,
            style: textTheme.titleMedium,
          ),
          SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('By :${news.source!.name}', style: textTheme.labelSmall),
              //Text(timeago.format(news.publishedAt), style: textTheme.labelSmall),
            ],
          ),
        ],
      ),
    );
  }
}
