import 'package:app_smartedu_3220/common/widgets/custom_input_field.dart';
import 'package:app_smartedu_3220/core/consts/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TitleAndField extends StatelessWidget {
  const TitleAndField({
    super.key,
    required this.title,
    this.field,
    this.controller,
    this.maxLines,
  });
  final String title;
  final Widget? field;
  final TextEditingController? controller;
  final int? maxLines;

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 4.h,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.only(left: 16.w),
          child: Text(
            title,
            style: Theme.of(context).textTheme.titleMedium!.copyWith(
              fontSize: 15.sp,
              fontWeight: FontWeight.w400,
              color: TextColors.textDefaultPrimary,
            ),
          ),
        ),
        field ?? CustomInputField(hintText: title, controller: controller, maxLines: maxLines,),
      ],
    );
  }
}
