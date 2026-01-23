import 'package:app_smartedu_3220/common/blocs/select/select_bloc.dart';
import 'package:app_smartedu_3220/common/widgets/custom_multiple_dropdown.dart';
import 'package:app_smartedu_3220/core/consts/app_colors.dart';
import 'package:app_smartedu_3220/features/customer/presentation/widget/title_and_input_cus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class MultiSelectField<T> extends StatelessWidget {
  final String title;
  final SelectBloc<List<T>> bloc;
  final Map<T, String> items;
  final String hint;
  final List<T> values;
  final bool maxHeightDropdownSize;
  final void Function(List<T> values)? onChanged;
  final bool isRequired;
  final bool isEnabled;
  final bool showSelectedCount;
  final int? maxSelection;

  const MultiSelectField({
    super.key,
    required this.title,
    required this.bloc,
    required this.items,
    required this.hint,
    this.values = const [],
    this.onChanged,
    this.maxHeightDropdownSize = true,
    this.isRequired = false,
    this.isEnabled = true,
    this.showSelectedCount = true,
    this.maxSelection,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SelectBloc<List<T>>, SelectState<List<T>>>(
      bloc: bloc,
      builder: (context, state) {
        // Ưu tiên giá trị từ state.value (từ bloc), nếu không có thì dùng values từ props
        final currentValues = (state.value != null && state.value!.isNotEmpty)
            ? state.value!
            : values;

        return TitleAndContentCus(
          title: title,
          isRequired: isRequired,
          input: CustomMultipleDropdown<T>(
            key: ValueKey(
              currentValues.length,
            ), // Force rebuild khi values thay đổi
            values: currentValues,
            paddingButton: EdgeInsets.only(
              top: 11.h,
              bottom: 11.h,
              left: 16.w,
              right: 16.w,
            ),
            items: items,
            maxHeightDropdown: maxHeightDropdownSize ? 270 : 135,
            shadowColor: BackgroundColors.backgroundDefaultPrimary,
            hintStyle: Theme.of(context).textTheme.bodyMedium!.copyWith(
              color: TextColors.textDefaultTertiary,
              fontSize: 17.sp,
              fontWeight: FontWeight.w400,
            ),
            hintText: hint,
            isEnabled: isEnabled,
            showSelectedCount: showSelectedCount,
            maxSelection: maxSelection,
            onChanged: (selectedValues) {
              bloc.add(Select(value: selectedValues));
              if (onChanged != null) onChanged!(selectedValues);
            },
            offset: Offset(0, 12.h),
          ),
        );
      },
    );
  }
}
