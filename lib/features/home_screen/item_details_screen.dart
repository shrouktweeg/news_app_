import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:news_api/core/styling/app_color.dart';
import 'package:news_api/core/styling/app_style.dart';
import 'package:news_api/core/widgets/custom_sized_box.dart';
import 'package:news_api/features/home_screen/models/articles_model.dart';
import 'package:news_api/features/home_screen/widgets/custom_cached_network_image.dart';
import 'package:news_api/features/home_screen/widgets/custom_general_item_details_widget.dart';


class ItemDetailsScreen extends StatelessWidget {
  final Article articlesModel;
  const ItemDetailsScreen({super.key, required this.articlesModel});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: AppColor.whiteColor,
      ),

      body: SizedBox(
        width: MediaQuery.of(context).size.width,
        height: MediaQuery.of(context).size.height,
        child: Stack(
          children: [
            CustomCachedNetworkImage(
              width: 430,
              height: 316,
              urlImage: articlesModel.urlToImage,
            ),
            Positioned(
              top: 250.h,
              child: Container(
                height: MediaQuery.of(context).size.height - 250.h,
                width: MediaQuery.of(context).size.width,
                padding: EdgeInsets.only(left: 32.w, right: 32.w, top: 24.h),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.vertical(
                    top: Radius.circular(32.r),
                  ),
                  color: AppColor.whiteColor,
                ),
                child: ListView(
                  children: [
                    CustomGeneralItemDetailsWidget(article: articlesModel),
                    CustomHeightSizedBox(height: 15),
                    Text(
                      articlesModel.description ?? "",
                      style: AppStyle.descriptionStyle,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
