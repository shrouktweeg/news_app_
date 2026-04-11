import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_api/core/styling/app_color.dart';
import 'package:news_api/core/styling/app_style.dart';
import 'package:news_api/features/search_screen/cubit/search_screen_cubit.dart';
import 'package:news_api/features/search_screen/cubit/search_screen_state.dart';

import '../../core/constants/constants.dart';
import '../home_screen/widgets/custom_list_view_items.dart';

class SearchItemsScreen extends StatefulWidget {
  final String query;
  const SearchItemsScreen({super.key,required this.query});

  @override
  State<SearchItemsScreen> createState() => _SearchItemsScreenState();
}

class _SearchItemsScreenState extends State<SearchItemsScreen> {
  @override
  void initState() {
context.read<SearchScreenCubit>().getSearchArticles(query: widget.query) ;
super.initState();
  }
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
      body:BlocBuilder<SearchScreenCubit,SearchScreenState>(builder: (context,state){
        if(state is SearchScreenLoadingState){
          return Center(
            child: CircularProgressIndicator(
              color: AppColor.primaryColor,
            ),
          );
        }
        else if(state is SearchScreenFailureState){
          return Center(
            child: Text(state.error.toString()),
          );
        }
        else if (state is SearchScreenSuccessState){
          if(state.articlesModel.totalResults==0){
            return Center(
              child: Text("no_results".tr()),
            );
          }
          else{
            return Column(
              children: [
                Expanded(
                    child: CustomListViewItems(articlesList: state.articlesModel.articles??[],))
              ],
            );
          }
        }
        return Center(
          child: Text("Something went wrong"),
        );
      }
      )
          );
  }
}
