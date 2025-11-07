import 'package:app_smartedu_3220/common/widgets/custom_cached_image.dart';
import 'package:app_smartedu_3220/core/consts/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AvatarAndName extends StatelessWidget {
  const AvatarAndName({super.key, required this.urlAvt, required this.name});
  final String urlAvt;
  final String name;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        spacing: 16.h,
        children: [
          ClipOval(
            child: CustomCachedImage(
              imagePath: urlAvt,
              width: 160.w,
              height: 160.w,
              fit: BoxFit.cover,
            ),
          ),
          Text(
            name,
            style: Theme.of(context).textTheme.titleLarge!.copyWith(
              fontSize: 20.sp,
              fontWeight: FontWeight.w600,
              color: TextColors.textDefaultPrimary,
            ),
          ),
        ],
      ),
    );
  }
}
