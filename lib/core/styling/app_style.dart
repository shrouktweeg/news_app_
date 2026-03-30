import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_color.dart';

class AppStyle{
  static TextStyle appBarTitle=GoogleFonts.inter(
          fontSize: 32.sp,
          fontWeight: FontWeight.w600,
          color: AppColor.blackColor,
  );  static TextStyle title=GoogleFonts.inter(
      fontWeight: FontWeight.w600,
      fontSize: 18.sp,
      color: AppColor.blackColor
  ); static TextStyle tabBarItem=GoogleFonts.inter(
      fontWeight: FontWeight.w600,
      fontSize: 14.sp,
      color: AppColor.blackColor
  );
  static TextStyle subTitleStyle=GoogleFonts.inter(
          fontSize: 12.sp,
          fontWeight: FontWeight.w400,
          color: AppColor.blackColor,
  ); static TextStyle descriptionStyle=GoogleFonts.inter(
          fontSize: 16.sp,
          fontWeight: FontWeight.w400,
          color: AppColor.greyColor,
  );  static TextStyle cancelButtonStyle=GoogleFonts.inter(
          fontSize: 14.sp,
          fontWeight: FontWeight.w500,
          color: AppColor.blueColor,
  );
}