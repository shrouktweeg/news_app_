import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:news_api/features/home_screen/models/articles_model.dart';

import '../../../core/styling/app_style.dart';
import '../../../core/widgets/custom_sized_box.dart';

class CustomGeneralItemDetailsWidget extends StatelessWidget {
final Article article;
  final double? width;
  final double? sizedBoxHeight;

  const CustomGeneralItemDetailsWidget({super.key, required this.article, this.sizedBoxHeight, this.width});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: width??double.infinity,
            child: Text(article.title??"",style: AppStyle.title,maxLines: 2,overflow: TextOverflow.ellipsis)),
        CustomHeightSizedBox(height: sizedBoxHeight??5),
        Row(
          children: [
            SizedBox(
              width:90.w,
                child: Text(article.author??"",style: AppStyle.subTitleStyle,overflow: TextOverflow.ellipsis,)),
            CustomWidthSizedBox(width: 5),
            SizedBox(
                width: 70.w,
                child: Text( DateFormat('YYY-MM-DD').format(  DateTime.parse(article.publishedAt??'')),style: AppStyle.subTitleStyle,overflow: TextOverflow.ellipsis)),
            ],
        ),
      ],
    );
  }
}
