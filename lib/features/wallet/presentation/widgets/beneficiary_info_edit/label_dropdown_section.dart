import 'package:app_smartedu_3220/common/blocs/select/select_bloc.dart';
import 'package:app_smartedu_3220/common/widgets/custom_dropdown.dart';
import 'package:app_smartedu_3220/core/consts/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LabelDropdownSection extends StatelessWidget {
  final String label;
  final String hintText;

  const LabelDropdownSection({
    super.key,
    required this.label,
    required this.hintText,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.only(left: 16.w),
          child: Text(
            label,
            style: TextTheme.of(context).labelSmall!.copyWith(
              color: TextColors.textDefaultPrimary,
              fontSize: 15.sp,
              fontWeight: FontWeight.w400,
              height: (20 / 15).sp,
              letterSpacing: -0.23.sp,
            ),
          ),
        ),

        SizedBox(height: 4.h),

        CustomDropdown(
          items: {0: 'Mevivu Bank', 1: 'Vietcombank', 2: 'MB Bank'},
          onChanged: (value) {
            context.read<SelectBloc<int>>().add(
              SelectEvent.select(value: value ?? 0),
            );
          },
          value: context.read<SelectBloc<int>>().state.maybeMap(
            (value) => value.value,
            orElse: () => 0,
          ),
          hintText: hintText,
        ),
      ],
    );
  }
}
