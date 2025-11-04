import 'package:app_smartedu_3220/core/consts/app_colors.dart';
import 'package:app_smartedu_3220/features/customer/presentative/page/customer_edit_info/widget/title_and_input.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../../common/blocs/select/select_bloc.dart';
import '../../../../../../common/widgets/custom_dropdown.dart';

class SelectField<T> extends StatelessWidget {
  final String title;
  final SelectBloc<T> bloc;
  final Map<T, String> items;
  final String hint;

  const SelectField({
    super.key,
    required this.title,
    required this.bloc,
    required this.items,
    required this.hint,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SelectBloc<T>, SelectState<T>>(
      bloc: bloc,
      builder: (context, state) {
        return TitleAndContentPrimary(
          title: title,
          input: CustomDropdown<T>(
            value: state.value,
            items: items,
            hintStyle: Theme.of(context).textTheme.bodyMedium!.copyWith(
              color: TextColors.textDefaultTertiary,
              fontSize: 17.sp,
              fontWeight: FontWeight.w400
            ),
            hintText: hint,
            onChanged: (value) {
              if (value != null) bloc.add(Select(value: value));
            },
          ),
        );
      },
    );
  }
}
