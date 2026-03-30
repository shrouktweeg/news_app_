import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:news_api/core/constants/constants.dart';
import 'package:news_api/core/styling/app_color.dart';
import 'package:news_api/core/styling/app_style.dart';
import 'package:news_api/features/home_screen/home_api_service/head_line_api_service.dart';
import 'package:news_api/features/home_screen/models/articles_model.dart';
import 'package:news_api/features/home_screen/widgets/custom_category.dart';
import 'package:news_api/features/home_screen/widgets/custom_general_item_widget.dart';
import 'package:news_api/features/home_screen/widgets/custom_list_view_items.dart';
import 'package:news_api/features/search_screen/widgets/search_icon_text_field.dart';

import '../../core/widgets/custom_sized_box.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('explore'.tr(), style: AppStyle.appBarTitle),
        toolbarHeight: 120.h,
        backgroundColor: AppColor.primaryColor,
        actions: [
          SearchIconTextField(),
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
      body: FutureBuilder(future:HeadLineApiService().getTopHeadLineArticles() ,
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
          ArticlesModel topHeadLineModel=snapShot.data as ArticlesModel;
          if(topHeadLineModel.totalResults==0){
            return Center(
              child: Text("no_results".tr()),
            );
          }
          else{
            return Column(
              children: [
                CustomHeightSizedBox(height: 16),
                CustomCategory(),
                CustomHeightSizedBox(height: 24),
                CustomGeneralItemWidget(
                  article:topHeadLineModel.articles![0] ,
                  horizontalPadding: 32.w,),
                CustomHeightSizedBox(height: 29),
                Expanded(
                    child: CustomListViewItems(articlesList: topHeadLineModel.articles??[],))
              ],
            );
          }
        }
        return Center(
          child: Text("Something went wrong"),
        );

      })
    );
  }
}
