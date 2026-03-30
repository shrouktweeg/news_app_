import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:news_api/core/widgets/custom_text_form_field.dart';

import '../../../core/navigation/routes_name.dart';
import '../../../core/styling/app_color.dart';

class SearchIconTextField extends StatefulWidget {
  const SearchIconTextField({super.key});

  @override
  State<SearchIconTextField> createState() => _SearchIconTextFieldState();
}

class _SearchIconTextFieldState extends State<SearchIconTextField> {
  bool isSearched = false;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
     isSearched?  CustomTextFormField(
          width: 200,
          hintText: 'search'.tr(),
          onFieldSubmitted: (value) {
            setState(() {
              isSearched = false;
            });
            GoRouter.of(
              context,
            ).pushNamed(RoutesName.searchScreenDetails, extra: value);
          },
        ):SizedBox.shrink(),
        IconButton(
          onPressed: () {
            setState(() {
              isSearched = !isSearched;
            });
          },
          icon: Icon(Icons.search, color: AppColor.blackColor),
        ),
      ],
    );
  }
}
