import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:news_api/core/navigation/routes_name.dart';

import 'outline_custom_button.dart';

class CustomCategory extends StatelessWidget {
  const CustomCategory({super.key});

  @override
  Widget build(BuildContext context) {
    return  Padding(
      padding:EdgeInsetsGeometry.directional(start: 32.w),
      child: SizedBox(
        height: 40.h,
        child: ListView(
          physics: BouncingScrollPhysics(),
          scrollDirection: Axis.horizontal,
          children: [
            OutlineCustomButton(onPressed: (){
              GoRouter.of(context).pushNamed(RoutesName.searchScreenDetails,extra:'travel'.tr() );
            },title: 'travel'.tr(),),
            OutlineCustomButton(onPressed: (){
              GoRouter.of(context).pushNamed(RoutesName.searchScreenDetails,extra:'technology'.tr() );
            },title: 'technology'.tr(),),
            OutlineCustomButton(onPressed: (){
              GoRouter.of(context).pushNamed(RoutesName.searchScreenDetails,extra:'business'.tr());
            },title: 'business'.tr(),),
            OutlineCustomButton(onPressed: (){
              GoRouter.of(context).pushNamed(RoutesName.searchScreenDetails,extra:'entertainment'.tr() );
            },title: 'entertainment'.tr(),),
          ],
        ),
      ),
    )
    ;
  }
}
