import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../../common/widgets/custom_input_field.dart';
import '../../../../../../core/consts/app_colors.dart';


class CustomerSearchField extends StatefulWidget {
  const CustomerSearchField({super.key});

  @override
  State<CustomerSearchField> createState() => _CustomerSearchFieldState();
}

class _CustomerSearchFieldState extends State<CustomerSearchField> {
  final _searchCon = TextEditingController();
@override
  void dispose() {
    // TODO: implement dispose
  _searchCon.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(16.w, 0.h, 16.w, 15.h),
      child: CustomInputField(
        controller: _searchCon,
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
      ),
    );
  }
}
