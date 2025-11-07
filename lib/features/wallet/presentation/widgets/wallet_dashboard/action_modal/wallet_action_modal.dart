import 'package:app_smartedu_3220/common/widgets/grabber.dart';
import 'package:app_smartedu_3220/common/widgets/modal_header.dart';
import 'package:app_smartedu_3220/core/consts/app_colors.dart';
import 'package:app_smartedu_3220/features/wallet/presentation/widgets/wallet_widget_module.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class WalletActionModal extends StatelessWidget {
  const WalletActionModal({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.vertical(top: Radius.circular(16.r)),
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(height: 8.h),

            Grabber(),

            SizedBox(height: 8.h),

            Padding(
              padding: EdgeInsets.only(left: 16.w, right: 16.w, bottom: 12.h),
              child: ModalHeader(title: 'Tác vụ'),
            ),

            SizedBox(height: 12.h),

            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: Column(
                children: [
                  ActionButton(
                    label: 'Thông tin thụ hưởng',
                    icon: Icons.account_balance,
                    onTap: () {
                      context.pop();

                      context.push('/wallet/infomation');
                    },
                  ),

                  Container(
                    width: double.infinity,
                    height: 1.h,
                    decoration: BoxDecoration(
                      color: ElementColors.elementDefaultSecondary,
                      borderRadius: BorderRadius.circular(2.5.r),
                    ),
                  ),

                  ActionButton(
                    label: 'Yêu cầu rút tiền',
                    icon: Icons.attach_money,
                    onTap: () {
                      context.pop();
                      context.push('/wallet/withdraw-request');
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
