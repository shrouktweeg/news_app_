import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:news_api/core/constants/constants.dart';
import 'package:news_api/core/styling/app_color.dart';
import 'package:news_api/core/styling/app_style.dart';
import 'package:news_api/features/home_screen/cubit/home_screen_cubit.dart';
import 'package:news_api/features/home_screen/cubit/home_screen_state.dart';
import 'package:news_api/features/home_screen/widgets/custom_category.dart';
import 'package:news_api/features/home_screen/widgets/custom_general_item_widget.dart';
import 'package:news_api/features/home_screen/widgets/custom_list_view_items.dart';
import 'package:news_api/features/search_screen/widgets/search_icon_text_field.dart';

import '../../core/widgets/custom_sized_box.dart';
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
context.read<HomeScreenCubit>().getTopHeadLineArticles();
    super.initState();
  }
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
       body: BlocBuilder<HomeScreenCubit,HomeScreenState>(builder: (context,state){
         if(state is HomeScreenLoadingState){
           return Center(
             child: CircularProgressIndicator(
               color: AppColor.primaryColor,
             ),
           );
         }
         else if (state is HomeScreenFailureState){
           return Center(
             child: Text(state.error),
           );
         }
         else if (state is HomeScreenSuccessState){
           if(state.articlesModel.totalResults==0){
             return Center(
               child: Text("no_results".tr()),
             );
           }
           else{
             return SingleChildScrollView(
               child: Column(
                 children: [
                   CustomHeightSizedBox(height: 16),
                   CustomCategory(),
                   CustomHeightSizedBox(height: 24),
                   CustomGeneralItemWidget(
                     article:state.articlesModel.articles![0] ,
                     horizontalPadding: 32.w,),
                   CustomHeightSizedBox(height: 29),
                   Expanded(
                       child: CustomListViewItems(articlesList: state.articlesModel.articles??[],))
                 ],
               ),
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

