import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:news_api/features/home_screen/models/articles_model.dart';
import 'package:news_api/features/home_screen/widgets/custom_cached_network_image.dart';
import 'package:news_api/features/home_screen/widgets/custom_general_item_details_widget.dart';

import '../../../core/styling/app_color.dart';
import '../../../core/widgets/custom_sized_box.dart';

class CustomGeneralItemWidget extends StatelessWidget {
  final double? horizontalPadding;
  final double? verticalPadding;
final Article article;

  const CustomGeneralItemWidget({super.key, this.horizontalPadding, this.verticalPadding, required this.article});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:  EdgeInsets.symmetric(horizontal: horizontalPadding??0,vertical: verticalPadding??0),
      child: Container(
        padding:  EdgeInsets.all(8.sp),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8.r),
            border: Border.all(color: AppColor.primaryColor)
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
        CustomCachedNetworkImage(width: 366,height: 206),
            CustomHeightSizedBox(height: 16),
           CustomGeneralItemDetailsWidget(article:article ,sizedBoxHeight: 16,)



          ],
        ),
      ),
    )
    ;
  }
}
