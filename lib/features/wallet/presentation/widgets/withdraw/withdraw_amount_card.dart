import 'package:app_smartedu_3220/core/consts/app_colors.dart';
import 'package:app_smartedu_3220/features/wallet/presentation/widgets/wallet_widget_module.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class WithdrawAmountCard extends StatelessWidget {
  final TextEditingController controller;
  final FocusNode focusNode;
  final double currentBalance;
  final void Function(String)? onChanged;
  final void Function()? onEditingComplete;

  const WithdrawAmountCard({
    super.key,
    required this.controller,
    required this.currentBalance,
    required this.focusNode,
    this.onChanged,
    this.onEditingComplete,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 4.h,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.only(left: 16.w),
          child: Text(
            'Số tiền cần rút',
            style: TextTheme.of(context).labelSmall!.copyWith(
              color: TextColors.textDefaultPrimary,
              fontSize: 15.sp,
              fontWeight: FontWeight.w400,
              height: (20 / 15).sp,
              letterSpacing: -0.23.sp,
            ),
          ),
        ),

        WithdrawInputField(
          controller: controller,
          focusNode: focusNode,
          currentBalance: currentBalance,
          onChanged: onChanged,
          onEditingComplete: onEditingComplete,
        ),
      ],
    );
  }
}
