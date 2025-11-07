import 'package:app_smartedu_3220/common/widgets/custom_input_field.dart';
import 'package:app_smartedu_3220/core/consts/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LabelInputSection extends StatelessWidget {
  final String label;
  final String hintText;

  final FocusNode focusNode;
  final TextEditingController controller;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final void Function()? onEditingComplete;
  final void Function(String value)? onChanged;
  final String? Function(String?)? validator;

  const LabelInputSection({
    super.key,
    required this.label,
    required this.hintText,
    required this.focusNode,
    required this.controller,
    this.keyboardType,
    this.textInputAction,
    this.onEditingComplete,
    this.onChanged,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.only(left: 16.w),
          child: Text(
            label,
            style: TextTheme.of(context).labelSmall!.copyWith(
              color: TextColors.textDefaultPrimary,
              fontSize: 15.sp,
              fontWeight: FontWeight.w400,
              height: (20 / 15).sp,
              letterSpacing: -0.23.sp,
            ),
          ),
        ),

        SizedBox(height: 4.h),

        CustomInputField(
          controller: controller,
          focusNode: focusNode,
          contentPadding: EdgeInsets.symmetric(
            horizontal: 16.w,
            vertical: 11.h,
          ),
          hintText: hintText,
          keyboardType: keyboardType,
          textInputAction: textInputAction,
          onEditingComplete: onEditingComplete,
          onChanged: onChanged,
          validator: validator,
          hintStyle: TextTheme.of(context).labelSmall!.copyWith(
            color: TextColors.textDefaultTertiary,
            fontSize: 17.sp,
            fontWeight: FontWeight.w400,
            height: (22 / 17).sp,
            letterSpacing: -0.43.sp,
          ),
          style: TextTheme.of(context).labelSmall!.copyWith(
            color: TextColors.textDefaultPrimary,
            fontSize: 17.sp,
            fontWeight: FontWeight.w400,
            height: (22 / 17).sp,
            letterSpacing: -0.43.sp,
          ),
        ),
      ],
    );
  }
}
