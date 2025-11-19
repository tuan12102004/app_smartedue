import 'package:app_smartedu_3220/common/widgets/custom_input_field.dart';
import 'package:app_smartedu_3220/core/consts/app_colors.dart';
import 'package:app_smartedu_3220/core/utils/pick_date.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart' as intl;

class DatePickerField extends StatelessWidget {
  final String label;
  final TextEditingController controller;

  const DatePickerField({
    super.key,
    required this.label,
    required this.controller,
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

        GestureDetector(
          onTap: () async {
            final result = await pickDate(context);
            if (result != null) {
              controller.text = intl.DateFormat('yyyy-MM-dd').format(result);
            }
          },

          child: CustomInputField(
            enabled: false,
            controller: controller,
            contentPadding: EdgeInsets.symmetric(
              horizontal: 16.w,
              vertical: 11.h,
            ),
            hintText: intl.DateFormat('dd/MM/yyyy').format(DateTime.now()),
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
            suffixIcon: Icon(
              Icons.edit_calendar,
              size: 22.sp,
              color: IconColors.iconDefaultSecondary,
            ),
          ),
        ),
      ],
    );
  }
}
