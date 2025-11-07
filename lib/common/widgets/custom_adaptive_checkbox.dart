import 'package:app_smartedu_3220/core/consts/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomAdaptiveCheckbox extends StatelessWidget {
  const CustomAdaptiveCheckbox({
    super.key,
    required this.value,
    this.onChanged,
  });
  final bool value;
  final void Function(bool?)? onChanged;

  @override
  Widget build(BuildContext context) {
    return Checkbox.adaptive(
      value: value,
      onChanged: onChanged,
      visualDensity: VisualDensity.compact,
      activeColor: SpecialColors.specialCheckBoxDefault,
      fillColor: WidgetStateColor.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return SpecialColors.specialCheckBoxDefault;
        }
        return Colors.transparent;
      }),
      side: BorderSide(color: SpecialColors.specialCheckBoxDefault, width: 2.w),
    );
  }
}
