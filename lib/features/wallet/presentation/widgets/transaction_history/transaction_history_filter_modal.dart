import 'package:app_smartedu_3220/common/widgets/grabber.dart';
import 'package:app_smartedu_3220/common/widgets/modal_header.dart';
import 'package:app_smartedu_3220/features/wallet/presentation/widgets/shared/wallet_custom_button.dart';
import 'package:app_smartedu_3220/features/wallet/presentation/widgets/transaction_history/date_picker_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class TransactionHistoryFilterModal extends StatelessWidget {
  final TextEditingController fromDateController;
  final TextEditingController toDateController;

  const TransactionHistoryFilterModal({
    super.key,
    required this.fromDateController,
    required this.toDateController,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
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
                child: ModalHeader(title: 'Bộ lọc nâng cao'),
              ),

              SizedBox(height: 12.h),

              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    DatePickerField(
                      label: 'Từ ngày',
                      controller: fromDateController,
                    ),

                    SizedBox(height: 20.h),

                    DatePickerField(
                      label: 'Đến ngày',
                      controller: toDateController,
                    ),

                    SizedBox(height: 20.h),

                    WalletCustomButton(
                      label: 'Áp dụng',
                      onPressed: () {
                        context.pop();
                      },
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
