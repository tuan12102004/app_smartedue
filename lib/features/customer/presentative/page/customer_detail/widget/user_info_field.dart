import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../../core/consts/app_colors.dart';


class UserInfoField extends StatelessWidget {
  final String label;
  final String value;
  final bool isTwoColumn;
  final String? secondLabel;
  final String? secondValue;
  final double? labelFontSize;
  final Color? labelColor;
  final double? valueFontSize;
  final Color? valueColor;

  const UserInfoField({
    super.key,
    required this.label,
    required this.value,
    this.isTwoColumn = false,
    this.secondLabel,
    this.secondValue,
    this.labelFontSize,
    this.labelColor,
    this.valueFontSize,
    this.valueColor,
  });

  @override
  Widget build(BuildContext context) {
    Widget buildField(String lbl, String val) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            lbl,
            style: Theme.of(context).textTheme.bodyLarge!.copyWith(
              fontSize: labelFontSize ?? 15.sp,
              color: labelColor ?? TextColors.textDefaultSecondary,
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(height: 4.h),
          Text(
            val,
            style: Theme.of(context).textTheme.titleLarge!.copyWith(
              fontSize: valueFontSize ?? 20.sp,
              color: valueColor ?? TextColors.textDefaultPrimary,
              fontWeight: FontWeight.w400,
            ),
          ),
        ],
      );
    }

    if (!isTwoColumn) {
      return Padding(
        padding: EdgeInsets.only(bottom: 16.h),
        child: buildField(label, value),
      );
    } else {
      return Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(bottom: 16.h),
              child: buildField(label, value),
            ),
          ),
          SizedBox(width: 16.w),
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(bottom: 16.h),
              child: buildField(secondLabel!, secondValue!),
            ),
          ),
        ],
      );
    }
  }
}
