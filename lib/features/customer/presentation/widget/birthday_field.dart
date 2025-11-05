import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';

import '../../../../common/widgets/custom_input_field.dart';
import '../../../../core/consts/app_colors.dart';
import '../page/customer_edit_info/widget/title_and_input.dart';

class BirthdayField extends StatefulWidget {
  final TextEditingController controller;

  const BirthdayField({
    super.key,
    required this.controller,
  });

  @override
  State<BirthdayField> createState() => _BirthdayFieldState();
}

class _BirthdayFieldState extends State<BirthdayField> {
  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
      initialDate: DateTime.now(),
    );

    if (picked != null) {
      widget.controller.text = DateFormat('dd/MM/yyyy').format(picked);
    }
  }
  @override
  Widget build(BuildContext context) {
    return TitleAndContentPrimary(
      title: 'Ngày sinh',
        input: CustomInputField(
          controller: widget.controller,
          readOnly: true,
          hintText: 'Ngày sinh',
          hintStyle: Theme.of(context).textTheme.bodyMedium!.copyWith(
            color: TextColors.textDefaultTertiary,
            fontSize: 17.sp,
            fontWeight: FontWeight.w400,
          ),
          suffixIcon: IconButton(
            icon: Icon(
              Icons.edit_calendar,
              color: IconColors.iconDefaultSecondary,
              size: 22.w,
            ),
            onPressed: _pickDate,
          ),
        ),
    );
  }
}
