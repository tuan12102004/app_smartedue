import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../../common/widgets/custom_shimmer.dart';

class ShimmerUserInfoField extends StatelessWidget {
  final bool isTwoColumn;
  const ShimmerUserInfoField({super.key, this.isTwoColumn = false});

  Widget _buildShimmerBlock({double labelWidth = 120, double valueWidth = 180, double labelHeight = 16, double valueHeight = 24}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 6.h, // tăng khoảng cách label/value
      children: [
        Container(
          width: labelWidth.w,
          height: labelHeight.h,
          decoration: BoxDecoration(
            color: Colors.grey.shade300,
            borderRadius: BorderRadius.circular(6.r),
          ),
        ),
        SizedBox(height: 6.h),
        Container(
          width: valueWidth.w,
          height: valueHeight.h,
          decoration: BoxDecoration(
            color: Colors.grey.shade300,
            borderRadius: BorderRadius.circular(8.r),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final shimmerChild = isTwoColumn
        ? Row(
      spacing: 24.w, // tăng khoảng cách giữa 2 column
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(child: _buildShimmerBlock(labelWidth: 120, valueWidth: 180)),
        Expanded(child: _buildShimmerBlock(labelWidth: 120, valueWidth: 160)),
      ],
    )
        : _buildShimmerBlock(labelWidth: 140, valueWidth: 220, labelHeight: 16, valueHeight: 24);

    return Padding(
      padding: EdgeInsets.only(bottom: 20.h), // tăng padding dưới
      child: CustomShimmer(
        isLoading: true,
        child: shimmerChild,
      ),
    );
  }
}
