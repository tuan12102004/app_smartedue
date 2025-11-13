import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../../common/widgets/custom_shimmer.dart';
import '../widget/shimmer_user_info_field.dart';

class CustomerDetailShimmer extends StatelessWidget {
  const CustomerDetailShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: ListView(
        children: [
          SizedBox(height: 16.h),
          Center(
            child: CustomShimmer(
              isLoading: true,
              child: CircleAvatar(
                radius: 50.r,
                backgroundColor: Colors.grey.shade300,
              ),
            ),
          ),
          SizedBox(height: 24.h),

          const ShimmerUserInfoField(),
          const ShimmerUserInfoField(isTwoColumn: true),
          const ShimmerUserInfoField(),
          const ShimmerUserInfoField(),
          const ShimmerUserInfoField(),
          const Divider(thickness: 0.5),
          const ShimmerUserInfoField(isTwoColumn: true),
          const ShimmerUserInfoField(),
          const ShimmerUserInfoField(),
          const Divider(thickness: 0.5),
          const ShimmerUserInfoField(),
          const ShimmerUserInfoField(),
        ],
      ),
    );
  }
}
