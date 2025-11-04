import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../../../common/widgets/custom_adaptive_tap_effect.dart';
import '../../../../../../common/widgets/custom_appbar.dart';
import '../../../../../../core/consts/app_colors.dart';

class AppbarAddNewCustomer extends StatelessWidget implements PreferredSizeWidget{
  const AppbarAddNewCustomer({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomAppbar(
      leading: IconButton(
        onPressed: () {
          context.pop();
        },
        icon: Icon(
          Icons.arrow_back_ios_new,
          size: 22.w,
          color: IconColors.iconNavigationBarEnabled,
        ),
      ),
      visibleBottom: false,
      title: Text(
        'Khách hàng mới',
        style: Theme.of(context).textTheme.labelMedium!.copyWith(
          color: TextColors.textNavigationBarDefault,
          fontSize: 17.sp,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  @override
  // TODO: implement preferredSize
  Size get preferredSize => Size.fromHeight(56.h);
}
