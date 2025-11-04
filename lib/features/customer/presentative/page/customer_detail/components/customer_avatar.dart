import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../../core/consts/app_images.dart';

class CustomerAvatar extends StatelessWidget {
  final double size;
  final String? image;

  const CustomerAvatar({
    super.key,
    this.size = 100, // width & height container
    this.image,
  });

  @override
  Widget build(BuildContext context) {
    final avatarImage = image ?? AppImages.rectangle;
    return Container(
      width: size.w,
      height: size.h,
      margin: EdgeInsets.symmetric(vertical: 16.h),
      child: Center(
        child: CircleAvatar(
          radius: (size / 2).r,
          backgroundColor: Colors.transparent,
          backgroundImage: AssetImage(avatarImage),
        ),
      ),
    );
  }
}
