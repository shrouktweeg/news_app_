import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:news_api/core/navigation/routes_name.dart';
import 'package:news_api/features/home_screen/models/articles_model.dart';

import 'custom_item_widget.dart';

class CustomListViewItems extends StatelessWidget {
  final List<Article>articlesList;
  const CustomListViewItems({super.key, required this.articlesList});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:EdgeInsets.symmetric(horizontal: 32.w,),
      child: ListView.builder(
          itemCount:articlesList.length,
        itemBuilder: (context,index){
            return CustomItemWidget(article: articlesList[index],
                onTap: (){
              GoRouter.of(context).pushNamed(RoutesName.articleDetails,extra: articlesList[index]);
                },);
        },
      ),
    );
  }
}
