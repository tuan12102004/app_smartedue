import 'package:app_smartedu_3220/common/widgets/custom_appbar.dart';
import 'package:app_smartedu_3220/core/consts/app_colors.dart';
import 'package:app_smartedu_3220/core/utils/util_methods.dart';
import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PolicyMobile extends StatelessWidget {
  const PolicyMobile({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppbar(
        title: Text(
          'Chính sách và điều khoản',
          style: Theme.of(context).textTheme.bodyLarge!.copyWith(
            color: Colors.black,
            fontWeight: FontWeight.w600,
          ),
        ),
        visibleBottom: false,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(16.w),
          child: Html(
            data:
                "<p>Lorem ipsum dolor sit amet consectetur. Sit commodo orci ultricies convallis nisi ut. Eget ipsum proin diam enim mauris placerat platea turpis. Gravida vel id viverra quam. Erat neque velit quisque in amet ornare. Facilisis duis morbi sed pellentesque senectus neque purus sit id. Mi pharetra porttitor suscipit sem dis pellentesque et id. Tellus risus semper congue magna scelerisque dictum turpis neque dui. Sed dui turpis in sit mauris suspendisse mus tellus enim. Rhoncus elementum malesuada platea neque urna odio ultricies. Ornare lectus placerat hac cursus ut sed adipiscing bibendum. Mi elementum morbi porttitor vulputate nisi commodo. Dictum morbi nisi est viverra odio tristique aliquam aenean felis. Velit quis pellentesque mattis nulla. Nulla pellentesque nisi consequat posuere tempus nisi. Mi lectus lorem pharetra dignissim et. Vulputate nulla eu lacus duis cursus. Lorem ipsum dolor sit amet consectetur. Sit commodo orci ultricies convallis nisi ut. Eget ipsum proin diam enim mauris placerat platea turpis. Gravida vel id viverra quam. Erat neque velit quisque in amet ornare. Facilisis duis morbi sed pellentesque senectus neque purus sit id. Mi pharetra porttitor suscipit sem dis pellentesque et id. Tellus risus semper congue magna scelerisque dictum turpis neque dui. Sed dui turpis in sit mauris suspendisse mus tellus enim. Rhoncus elementum malesuada platea neque urna odio ultricies. Ornare lectus placerat hac cursus ut sed adipiscing bibendum. Mi elementum morbi porttitor vulputate nisi commodo. Dictum morbi nisi est viverra odio tristique aliquam aenean felis. Velit quis pellentesque mattis nulla. Nulla pellentesque nisi consequat posuere tempus nisi. Mi lectus lorem pharetra dignissim et. Vulputate nulla eu lacus duis cursus.</p><a href='https://www.facebook.com/'>Link</a>",
            onLinkTap: (url, attributes, element) async {
              if (url != null) {
                await openLink(context: context, link: url);
              }
            },
            style: {
              "p": Style(
                fontSize: FontSize(16.sp),
                color: TextColors.textDefaultPrimary,
                fontWeight: FontWeight.w400,
              ),
            },
          ),
        ),
      ),
    );
  }
}
