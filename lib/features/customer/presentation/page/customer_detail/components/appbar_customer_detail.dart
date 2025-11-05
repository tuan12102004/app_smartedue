import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../../../common/widgets/custom_adaptive_tap_effect.dart';
import '../../../../../../common/widgets/custom_appbar.dart';
import '../../../../../../core/consts/app_colors.dart';

class AppbarCustomerDetail extends StatelessWidget implements PreferredSizeWidget{
  const AppbarCustomerDetail({super.key});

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
        'Khách hàng',
        style: Theme.of(context).textTheme.labelMedium!.copyWith(
          color: TextColors.textNavigationBarDefault,
          fontSize: 17.sp,
          fontWeight: FontWeight.w600,
        ),
      ),
      actions: [
        Padding(
          padding: EdgeInsets.only(right: 16.w),
          child: CustomAdaptiveTapEffect(
            onPressed: () {
              context.push('/customer/customer-edit',extra: {
                'id' : 1,
                'name': 'Nguyễn Thanh Thành',
                'gender': 'Nam',
                'birthday': '19/03/2004',
                'email': 'abc@email.com',
                'phone': '098787783',
                'customerType': 'VIP',
                'city': 'Hồ Chí Minh',
                'ward': '8',
                'area': 'Tân Định',
                'unit': '098',
                'school': 'Hiệu trưởng',
                'position': 'Sinh viên',
                'request': 'Quan tâm tới EduPro, đặc biệt các tính năng liên quan điểm số và liên hệ phụ huynh.',
                'note': 'Yêu cầu demo sớm nhất có thể',
              });
            },
            child: Icon(
              Icons.edit,
              color: IconColors.iconNavigationBarEnabled,
              size: 22.w,
            ),
          ),
        ),
      ],
    );
  }

  @override
  // TODO: implement preferredSize
  Size get preferredSize => Size.fromHeight(56.h);
}
