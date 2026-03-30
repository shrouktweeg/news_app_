import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:news_api/core/styling/app_color.dart';
import 'package:news_api/core/styling/app_style.dart';
import 'package:news_api/features/home_screen/models/articles_model.dart';
import 'package:news_api/features/search_screen/search_api_service/search_api_service.dart';

import '../../core/constants/constants.dart';
import '../home_screen/widgets/custom_list_view_items.dart';

class SearchItemsScreen extends StatelessWidget {
  final String query;
  const SearchItemsScreen({super.key, required this.query});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:AppColor.whiteColor ,
      appBar: AppBar(
        title: Text('searchResults'.tr(),style: AppStyle.appBarTitle,),
        centerTitle: true,
        backgroundColor: AppColor.whiteColor,
        actions: [
          IconButton(onPressed: (){
            if(context.locale.languageCode=='ar'){
              context.setLocale(Locale('en'));
            }
            else{
              context.setLocale(Locale('ar'));
            }
            Constants.language=context.locale.languageCode;
          }, icon: Icon(Icons.language))
        ],

      ),
      body: FutureBuilder(future:SearchApiService().getSearchArticles(query: query) ,
          builder: (context,snapShot){
            if(snapShot.connectionState==ConnectionState.waiting){
              return Center(
                child: CircularProgressIndicator(
                  color: AppColor.primaryColor,
                ),
              );
            }
            else if(snapShot.hasError){
              return Center(
                child: Text(snapShot.error.toString()),
              );
            }
            else if(snapShot.hasData){
              ArticlesModel searchArticlesModel=snapShot.data as ArticlesModel;
              if(searchArticlesModel.totalResults==0){
                return Center(
                  child: Text("no_results".tr()),
                );
              }
              else{
                return Column(
                  children: [
                    Expanded(
                        child: CustomListViewItems(articlesList: searchArticlesModel.articles??[],))
                  ],
                );
              }
            }
            return Center(
              child: Text("Something went wrong"),
            );

          }),
    );
  }
}
