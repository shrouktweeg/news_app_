import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/styling/app_color.dart';

class CustomCachedNetworkImage extends StatelessWidget {
  final String? urlImage;
  final double width;
  final double height;
  const CustomCachedNetworkImage({super.key, this.urlImage, required this.width, required this.height});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius:BorderRadius.circular(8.r),
      child: CachedNetworkImage(
        fit: BoxFit.cover,
        errorWidget: (context,url,error)=>Icon(Icons.error),
        placeholder: (context, url) => Center(child: CircularProgressIndicator(color: AppColor.primaryColor,)),
        width: width.w,
        height: height.h,
        imageUrl: urlImage??'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRfW7v1P0xKgsEAkEzsrsLqKXDVMTfgTum0dQ&s',),
    );
  }
}
