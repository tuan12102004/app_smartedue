import 'package:app_smartedu_3220/core/consts/app_colors.dart';
import 'package:app_smartedu_3220/features/wallet/presentation/widgets/wallet_widget_module.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class WithdrawActionBottom extends StatelessWidget {
  final bool enable;
  final VoidCallback onPressed;

  const WithdrawActionBottom({
    super.key,
    required this.onPressed,
    required this.enable,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(
                width: 0.6.w,
                color: BorderColors.borderDefaultDefault,
              ),
            ),
          ),
        ),

        Padding(
          padding: EdgeInsets.only(
            left: 16.w,
            right: 16.w,
            top: 16.h,
            bottom: 40.h,
          ),
          child: WalletCustomButton(
            enable: enable,
            label: 'Gửi yêu cầu',
            onPressed: onPressed,
          ),
        ),
      ],
    );
  }
}
