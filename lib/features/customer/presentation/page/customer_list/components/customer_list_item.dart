import 'package:app_smartedu_3220/common/widgets/custom_cached_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../../common/widgets/custom_adaptive_tap_effect.dart';
import '../../../../../../common/widgets/custom_list_tile.dart';
import '../../../../../../core/consts/app_colors.dart';

class CustomerListItem extends StatelessWidget {
  final String name;
  final String phone;
  final VoidCallback onTap;

  const CustomerListItem({
    super.key,
    required this.name,
    required this.phone,
    required this.onTap,
  });
  @override
  Widget build(BuildContext context) {
    return CustomAdaptiveTapEffect(
      onPressed: onTap,
      child: Padding(
        padding: EdgeInsets.only(bottom: 20.h, left: 16.w),
        child: CustomListTile(
          horizontalTitleGap: 0,
          title: Row(
            spacing: 12.w,
            children: [
              Container(
                width: 60.r,
                height: 60.r,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                ),
                clipBehavior: Clip.antiAlias,
                child: Center(
                  child: CustomCachedImage(
                    imagePath:
                        'https://cafebiz.cafebizcdn.vn/162123310254002176/2023/10/25/395077889-7098397910172002-7185806433740806974-n-4208-1698218520400-169821852049895214161.jpg',
                    width: 60.r,
                    height: 60.r,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              // Name + Phone
              Column(
                spacing: 8.h,
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    name,
                    style: Theme.of(context).textTheme.titleMedium!.copyWith(
                      fontSize: 17.sp,
                      color: TextColors.textDefaultPrimary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    phone,
                    style: Theme.of(context).textTheme.titleMedium!.copyWith(
                      color: TextColors.textDefaultSecondary,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
