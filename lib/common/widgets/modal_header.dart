import 'package:app_smartedu_3220/common/widgets/custom_inkwell_button.dart';
import 'package:app_smartedu_3220/core/consts/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class ModalHeader extends StatelessWidget {
  final String title;

  const ModalHeader({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: TextTheme.of(context).displaySmall!.copyWith(
            color: TextColors.textDefaultPrimary,
            fontSize: 22.sp,
            fontWeight: FontWeight.w700,
            height: (28 / 22).sp,
            letterSpacing: -0.26.sp,
          ),
        ),

        CustomInkwellButton(
          icon: Icons.close,
          size: 20.sp,
          color: IconColors.iconDefaultSecondary,
          onTap: () {
            context.pop();
          },
          padding: EdgeInsets.all(4.r),
          backgroundColor: ElementColors.elementDefaultTertiary,
        ),
      ],
    );
  }
}
