import 'package:app_smartedu_3220/common/extensions/double_extension.dart';
import 'package:app_smartedu_3220/common/widgets/custom_inkwell_button.dart';
import 'package:app_smartedu_3220/core/consts/app_colors.dart';
import 'package:app_smartedu_3220/core/consts/app_vectors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

class PendingCommissionInfo extends StatelessWidget {
  final double pendingCommission;

  const PendingCommissionInfo({super.key, required this.pendingCommission});

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          decoration: BoxDecoration(
            color: BackgroundColors.backgroundBrandTertiary,
            borderRadius: BorderRadius.circular(6.r),
          ),
          child: Padding(
            padding: EdgeInsets.all(12.r),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                SizedBox(width: 80.w),

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Hoa hồng chờ xử lý',
                        style: TextTheme.of(context).displaySmall!.copyWith(
                          color: TextColors.textDefaultSecondary,
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w400,
                          height: (16 / 12).sp,
                          letterSpacing: 0,
                        ),
                      ),
                      Text(
                        '${pendingCommission.toThousand()} VND',
                        style: TextTheme.of(context).displaySmall!.copyWith(
                          color: TextColors.textDefaultPrimary,
                          fontSize: 15.sp,
                          fontWeight: FontWeight.w600,
                          height: (20 / 15).sp,
                          letterSpacing: -0.023.sp,
                        ),
                      ),
                    ],
                  ),
                ),

                CustomInkwellButton(
                  icon: Icons.chevron_right,
                  size: 24.sp,
                  color: IconColors.iconBrandPrimary,
                  onTap: () {
                    context.push('/wallet/commission-pending');
                  },
                ),
              ],
            ),
          ),
        ),

        Positioned(
          left: 14.918.w,
          top: -14.h,
          child: SvgPicture.asset(
            AppVectors.wallet,
            width: 53.624.w,
            height: 64.h,
          ),
        ),
      ],
    );
  }
}
