import 'package:app_smartedu_3220/common/widgets/custom_appbar.dart';
import 'package:app_smartedu_3220/core/consts/app_colors.dart';
import 'package:app_smartedu_3220/features/account/presentation/widgets/item_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ContactMobile extends StatelessWidget {
  const ContactMobile({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppbar(
        title: Text(
          'Liên hệ hỗ trợ',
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
          child: Column(
            spacing: 20.h,
            children: [
              ItemBorder(
                onPressed: () {},
                child: Row(
                  spacing: 6.w,
                  children: [
                    Icon(
                      Icons.phone_rounded,
                      color: IconColors.iconDefaultPrimary,
                      size: 24.w,
                    ),
                    Text(
                      "Gọi đến số tổng đài",
                      style: Theme.of(context).textTheme.titleMedium!.copyWith(
                        fontSize: 17.sp,
                        fontWeight: FontWeight.w400,
                        color: TextColors.textDefaultPrimary,
                      ),
                    ),
                  ],
                ),
              ),
              ItemBorder(
                onPressed: () {},
                child: Row(
                  spacing: 6.w,
                  children: [
                    Icon(
                      Icons.message_rounded,
                      color: IconColors.iconDefaultPrimary,
                      size: 24.w,
                    ),
                    Text(
                      "Nhắn tin cho bộ phận hỗ trợ",
                      style: Theme.of(context).textTheme.titleMedium!.copyWith(
                        fontSize: 17.sp,
                        fontWeight: FontWeight.w400,
                        color: TextColors.textDefaultPrimary,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
