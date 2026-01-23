import 'package:app_smartedu_3220/core/utils/pick_date.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';

import '../../../../common/widgets/custom_input_field.dart';
import '../../../../core/consts/app_colors.dart';
import 'title_and_input_cus.dart';

class BirthdayField extends StatefulWidget {
  final TextEditingController controller;
  final bool isEnabled;

  const BirthdayField({
    super.key,
    required this.controller,
    this.isEnabled = true,
  });

  @override
  State<BirthdayField> createState() => _BirthdayFieldState();
}

class _BirthdayFieldState extends State<BirthdayField> {
  DateTime _getInitialDate() {
    try {
      final text = widget.controller.text.trim();
      if (text.isEmpty || text == 'N/A') return DateTime.now();
      return DateFormat('dd/MM/yyyy').parse(text);
    } catch (_) {
      return DateTime.now();
    }
  }

  Future<void> _pickDate() async {
    // final picked = await showDatePicker(
    //   context: context,
    //   firstDate: DateTime(1900),
    //   lastDate: DateTime.now(),
    //   initialDate: _getInitialDate(),
    // );

    final picked = await pickDate(
      context: context,
      initialDate: widget.controller.text.isNotEmpty
          ? DateFormat('dd/MM/yyyy').parse(widget.controller.text.trim())
          : DateTime.now(),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );

    if (picked != null) {
      setState(() {
        widget.controller.text = DateFormat('dd/MM/yyyy').format(picked);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return TitleAndContentCus(
      title: 'Ngày sinh',
      isRequired: true,
      input: CustomInputField(
        controller: widget.controller,
        readOnly: true,
        hintText: 'Ngày sinh',
        hintStyle: Theme.of(context).textTheme.bodyMedium!.copyWith(
          color: TextColors.textDefaultTertiary,
          fontSize: 17.sp,
          fontWeight: FontWeight.w400,
        ),
        onTap: widget.isEnabled ? _pickDate : null,
        suffixIcon: IconButton(
          icon: Icon(
            Icons.edit_calendar,
            color: IconColors.iconDefaultSecondary,
            size: 22.w,
          ),
          onPressed: widget.isEnabled ? _pickDate : null,
        ),
      ),
    );
  }
}
