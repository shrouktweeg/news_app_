import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/styling/app_color.dart';
import '../../../core/styling/app_style.dart';

class OutlineCustomButton extends StatelessWidget {
  final void Function()? onPressed;
  final double? borderRadius;
  final String? title;
  final Color? backgroundColor;
  final double? horizontalPadding;
  final bool isClicked;

  const OutlineCustomButton({super.key, this.onPressed,  this.title, this.borderRadius,  this.backgroundColor,  this.horizontalPadding,  this.isClicked=false});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal:horizontalPadding??12.w),
      child: OutlinedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor:isClicked?AppColor.primaryColor:AppColor.whiteColor,
          shape:RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(borderRadius??56.r),
              side: BorderSide(color: AppColor.primaryColor,),),
        ),
        child: Text(title??"",style: AppStyle.tabBarItem,),
      ),
    );
  }
}
