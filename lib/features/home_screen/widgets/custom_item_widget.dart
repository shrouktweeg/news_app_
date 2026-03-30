import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:news_api/features/home_screen/models/articles_model.dart';

import '../../../core/styling/app_color.dart';
import 'custom_cached_network_image.dart';
import 'custom_general_item_details_widget.dart';

class CustomItemWidget extends StatelessWidget {
 final Article article;
final void Function()? onTap;
  const CustomItemWidget({super.key, this.onTap, required this.article});

  @override
  Widget build(BuildContext context) {
    return  InkWell(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.only(bottom: 24.h),
        padding:  EdgeInsets.only(left:8.w),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8.r),
            border: Border.all(color: AppColor.primaryColor)
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            CustomGeneralItemDetailsWidget(article: article,width: 238.w,),
            CustomCachedNetworkImage(width: 112,height: 80,urlImage:article.urlToImage ,),

          ],
        ),
      ),
    );
  }
}
