import 'package:app_smartedu_3220/core/consts/app_colors.dart';
import 'package:app_smartedu_3220/features/customer/presentation/widget/title_and_input_cus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../common/blocs/select/select_bloc.dart';
import '../../../../common/widgets/custom_dropdown.dart'; // import bản mới

class SelectField<T> extends StatelessWidget {
  final String title;
  final SelectBloc<T> bloc;
  final Map<T, String>? items;
  final String hint;
  final T? value;
  final bool maxHeightDropdownSize;
  final void Function(T value)? onChanged;
  final VoidCallback? onDropdownOpened; // thêm callback khi mở dropdown
  final ScrollController? scrollController;
  final bool isRequired;
  final bool isEnabled;

  const SelectField({
    super.key,
    required this.title,
    required this.bloc,
    this.items,
    required this.hint,
    this.value,
    this.onChanged,
    this.maxHeightDropdownSize = true,
    this.scrollController,
    this.onDropdownOpened,
    this.isRequired = false,
    this.isEnabled = false,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SelectBloc<T>, SelectState<T>>(
      bloc: bloc,
      builder: (context, state) {
        final dropdownItems = items ?? {};
        final currentValue = value != null && dropdownItems.containsKey(value)
            ? value
            : dropdownItems.containsKey(state.value)
            ? state.value
            : null;

        return TitleAndContentCus(
          title: title,
          isRequired: isRequired,
          input: CustomDropdown<T>(
            // dùng bản mới
            value: currentValue,
            paddingButton: EdgeInsets.only(
              top: 11.h,
              bottom: 11.h,
              left: 16.w,
              right: 16.w,
            ),
            items: dropdownItems,
            maxHeightDropdown: maxHeightDropdownSize ? 270 : 135,
            shadowColor: BackgroundColors.backgroundDefaultPrimary,
            hintStyle: Theme.of(context).textTheme.bodyMedium!.copyWith(
              color: TextColors.textDefaultTertiary,
              fontSize: 17.sp,
              fontWeight: FontWeight.w400,
            ),
            hintText: hint,
            isEnabled: isEnabled,
            onChanged: (value) {
              if (value != null) {
                bloc.add(Select(value: value));
                if (onChanged != null) onChanged!(value);
              }
            },
            offset: Offset(0, 12.h), // bạn có thể chỉnh offset nếu cần
          ),
        );
      },
    );
  }
}
