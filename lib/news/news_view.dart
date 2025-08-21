import 'package:flutter/material.dart';
import 'package:news/Api/api_service.dart';
import 'package:news/app_Theme.dart';
import 'package:news/main.dart';
import 'package:news/models/news_response/news.dart';
import 'package:news/models/sources_request/source.dart';
import 'package:news/news/news_item.dart';
import 'package:news/news/tab_item.dart';
import 'package:news/widgets/error_indecator.dart';
import 'package:news/widgets/loading_indecator.dart';

class NewsView extends StatefulWidget {
  NewsView({required this.categoryId});
  String categoryId;

  @override
  State<NewsView> createState() => _NewsViewState();
}

class _NewsViewState extends State<NewsView> {
  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: ApiService.getSource(widget.categoryId),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return LoadingIndecator();
        } else if (snapshot.hasError || snapshot.data?.status != 'ok') {
          return ErrorIndecator();
        } else {
          List<Source> sources= snapshot.data?.sources ??[];

          return Column(
            children: [
              DefaultTabController(
                length: sources.length,
                child: TabBar(
                  isScrollable: true,
                  dividerColor: Colors.transparent,
                  indicatorColor: AppTheme.white,
                  tabAlignment: TabAlignment.start,
                  labelPadding: EdgeInsetsDirectional.only(end: 16),
                  tabs:
                      sources
                          .map(
                            (source) => TabItem(
                              source: source,
                              isSelected:
                                  currentIndex == sources.indexOf(source),
                            ),
                          )
                          .toList(),
                  onTap: (index) {
                    if (currentIndex == index) return;
                    currentIndex = index;
                    setState(() {});
                  },
                ),
              ),
              Expanded(
                child: FutureBuilder(
                 future: ApiService.getNews(sources[currentIndex].id!),
                 builder:(context,snapshot){
                   if (snapshot.connectionState == ConnectionState.waiting) {
                     return LoadingIndecator();
                   } else if (snapshot.hasError || snapshot.data?.status != 'ok') {
                     return ErrorIndecator();
                   } else{

                     List<News> newsList= snapshot.data?.newsList ?? [];

                    return  ListView.separated(
                  padding: EdgeInsets.only(top: 16, left: 16, right: 16),
                  itemBuilder: (_, index) => NewsItem(newsList[index]),
                  separatorBuilder: (_, _) => SizedBox(height: 16),
                  itemCount: newsList.length,
                   );
                   }
                   
                 } )
                
                
                
                
               
              ),
            ],
          );
        }
      },
    );
  }
}
