import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../../common/widgets/custom_cached_image.dart';

class CustomerAvatarDetail extends StatelessWidget {
  final double size;
  final String? image;

  const CustomerAvatarDetail({
    super.key,
    this.size = 100,
    this.image,
  });

  @override
  Widget build(BuildContext context) {
    final avatarImage = image;

    return Container(
      width: size.w,
      height: size.h,
      margin: EdgeInsets.symmetric(vertical: 16.h),
      decoration: const BoxDecoration(
        shape: BoxShape.circle,
      ),
      clipBehavior: Clip.antiAlias,
      child: avatarImage != null && avatarImage.isNotEmpty
          ? Center(
            child: CustomCachedImage(
                    imagePath: avatarImage,
                    width: size.w,
                    height: size.h,
                    fit: BoxFit.cover,
                  ),
          )
          : Center(
            child: CustomCachedImage(
              imagePath: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTHUV4i5JNuLHnELyqGoCNRdVcjtIOnoQMI8Q&s',
              width: size.w,
              height: size.h,
              fit: BoxFit.cover,
            ),
          ),
    );
  }
}
