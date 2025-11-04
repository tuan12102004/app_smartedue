import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../../common/widgets/custom_adaptive_tap_effect.dart';
import '../../../../../../common/widgets/custom_list_tile.dart';
import '../../../../../../core/consts/app_colors.dart';
import '../../../../../../core/consts/app_images.dart';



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
        padding: EdgeInsets.only(bottom: 16.h),
        child: CustomListTile(
          horizontalTitleGap: 12.w,
          leading: SizedBox(
            width: 60.w,
            height: 60.h,
            child: Center(
              child: CircleAvatar(
                backgroundColor: Colors.transparent,
                backgroundImage: AssetImage(AppImages.rectangle),
              ),
            ),
          ),
          title: Text(
            name,
            style: Theme.of(context).textTheme.titleMedium!.copyWith(
              fontSize: 17.sp,
              color: TextColors.textDefaultPrimary,
              fontWeight: FontWeight.w600,
            ),
          ),
          subtitle: Text(
            phone,
            style: Theme.of(context).textTheme.titleMedium!.copyWith(
              color: TextColors.textDefaultSecondary,
              fontWeight: FontWeight.w400,
            ),
          ),
        ),
      ),
    );
  }
}
