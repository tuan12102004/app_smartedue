import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../../common/widgets/custom_input_field.dart';
import '../../../../../../core/consts/app_colors.dart';

class CustomerSearchField extends StatefulWidget {
  final TextEditingController? controller;
  final ValueChanged<String>? onChanged;

  const CustomerSearchField({
    super.key,
    this.controller,
    this.onChanged,
  });

  @override
  State<CustomerSearchField> createState() => _CustomerSearchFieldState();
}

class _CustomerSearchFieldState extends State<CustomerSearchField> {
  Timer? _debounce;

  TextEditingController get _controller =>
      widget.controller ?? _internalController!;
  TextEditingController? _internalController;

  @override
  void initState() {
    super.initState();
    _internalController = widget.controller ?? TextEditingController();
  }

  @override
  void dispose() {
    _debounce?.cancel();
    if (widget.controller == null) {
      _internalController?.dispose();
    }
    super.dispose();
  }

  void _onSearchChanged(String value) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 500), () {
      widget.onChanged?.call(value);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(16.w, 1.h, 16.w, 15.h),
      child: CustomInputField(
        controller: _controller,
        fillColor: ElementColors.elementDefaultQuaternary,
        prefixIcon: Icon(
          Icons.search,
          size: 22.w,
          color: IconColors.iconDefaultSecondary,
        ),
        hintText: 'Nhập tên hoặc số điện thoại',
        hintStyle: Theme.of(context).textTheme.bodyMedium!.copyWith(
          fontSize: 17.sp,
          fontWeight: FontWeight.w400,
          color: TextColors.textDefaultSecondary,
        ),
        onChanged: _onSearchChanged,
      ),
    );
  }
}
