import 'package:app_smartedu_3220/common/extensions/string_extension.dart';
import 'package:app_smartedu_3220/core/consts/app_colors.dart';
import 'package:app_smartedu_3220/core/services/formatter_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class WithdrawInputField extends StatelessWidget {
  final TextEditingController controller;
  final FocusNode focusNode;
  final double currentBalance;
  final void Function(String)? onChanged;
  final void Function()? onEditingComplete;

  const WithdrawInputField({
    super.key,
    required this.controller,
    required this.focusNode,
    required this.currentBalance,
    this.onChanged,
    this.onEditingComplete,
  });

  String? withdrawValidator(String? value, double currentBalance) {
    if (value == null || value.trim().isEmpty) {
      return 'Vui lòng nhập số tiền cần rút';
    }

    final parsed = value.parseMoney().toDouble();

    if (parsed <= 0) {
      return 'Số tiền phải lớn hơn 0';
    }

    if (parsed > currentBalance) {
      return 'Số tiền lớn hơn số dư có thể rút';
    }

    return null;
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      focusNode: focusNode,
      keyboardType: TextInputType.number,
      inputFormatters: [FormatterService.moneyFormatter],
      onChanged: onChanged,
      onEditingComplete: onEditingComplete,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      validator: (value) => withdrawValidator(value, currentBalance),
      decoration: InputDecoration(
        isDense: true,
        contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 11.h),
        border: _buildDefaultBorder(),
        enabledBorder: _buildDefaultBorder(),
        focusedBorder: _buildDefaultBorder(),
        errorBorder: _buildErrorBorder(),
        disabledBorder: _buildDefaultBorder(),
        focusedErrorBorder: _buildErrorBorder(),
        hintText: 'Nhập số tiền cần rút',
        hintStyle: _buildHintTextStyle(context),
        errorStyle: _buildErrorTextStyle(context),
      ),
      style: _buildDefaultTextStyle(context),
    );
  }

  OutlineInputBorder _buildDefaultBorder() {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(12.r),
      borderSide: BorderSide(
        width: 0.5.w,
        color: BorderColors.borderInputFieldDefault,
      ),
    );
  }

  OutlineInputBorder _buildErrorBorder() {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(12.r),
      borderSide: BorderSide(
        width: 0.5.w,
        color: BorderColors.borderInputFieldWrong,
      ),
    );
  }

  TextStyle _buildHintTextStyle(BuildContext context) {
    return TextTheme.of(context).labelSmall!.copyWith(
      color: TextColors.textDefaultQuaternary,
      fontSize: 17.sp,
      fontWeight: FontWeight.w400,
      height: (22 / 17).sp,
      letterSpacing: -0.43.sp,
    );
  }

  TextStyle _buildDefaultTextStyle(BuildContext context) {
    return TextTheme.of(context).labelSmall!.copyWith(
      color: TextColors.textDefaultPrimary,
      fontSize: 17.sp,
      fontWeight: FontWeight.w400,
      height: (22 / 17).sp,
      letterSpacing: -0.43.sp,
    );
  }

  TextStyle _buildErrorTextStyle(BuildContext context) {
    return TextTheme.of(context).labelSmall!.copyWith(
      color: TextColors.textInputFieldWrongMessage,
      fontSize: 12.sp,
      fontWeight: FontWeight.w400,
      height: (16 / 12).sp,
      letterSpacing: 0,
    );
  }
}
