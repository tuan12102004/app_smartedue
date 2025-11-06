import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:app_smartedu_3220/common/blocs/select/select_bloc.dart';
import 'package:app_smartedu_3220/common/widgets/custom_dropdown.dart';

class SelectDropdownField extends StatelessWidget {
  const SelectDropdownField({
    super.key,
    required this.label,
    required this.items,
    required this.hintText,
    this.validatorText,
    required this.bloc,
  });

  final String label;
  final Map<int, String> items;
  final String hintText;
  final String? validatorText;
  final SelectBloc<int> bloc;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SelectBloc<int>, SelectState<int>>(
      bloc: bloc,
      builder: (context, state) {
        return FormField<int>(
          initialValue: state.value,
          validator: (value) => value == null ? validatorText : null,
          builder: (field) => Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomDropdown<int>(
                value: state.value,
                items: items,
                hintText: hintText,
                borderButton: field.hasError
                    ? Border.all(width: 0.5.w, color: Colors.red)
                    : null,
                onChanged: (value) {
                  bloc.add(Select(value: value ?? 0));
                  field.didChange(value);
                },
              ),
              if (field.hasError)
                Padding(
                  padding: EdgeInsets.only(left: 12.w, top: 6.h),
                  child: Text(
                    field.errorText ?? "",
                    style: Theme.of(context).textTheme.bodySmall!.copyWith(
                          fontWeight: FontWeight.w400,
                          letterSpacing: 0.4,
                          color: Colors.red,
                        ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}
