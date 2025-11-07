import 'package:app_smartedu_3220/common/blocs/select/select_bloc.dart';
import 'package:app_smartedu_3220/common/widgets/custom_adaptive_button.dart';
import 'package:app_smartedu_3220/common/widgets/custom_input_field.dart';
import 'package:app_smartedu_3220/core/consts/app_colors.dart';
import 'package:app_smartedu_3220/core/utils/util_methods.dart';
import 'package:app_smartedu_3220/features/order/presentation/pages/new_order/components/select_dropdown_field.dart';
import 'package:app_smartedu_3220/features/order/presentation/pages/new_order/components/title_and_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

class Step1Form extends StatelessWidget {
  const Step1Form({
    super.key,
    required this.genderBloc,
    required this.cityBloc,
    required this.wardBloc,
    required this.areaBloc,
    required this.codeBloc,
    required this.formKey,
    required this.fullNameCon,
    required this.birthDayCon,
    required this.phoneCon,
    required this.emailCon,
    required this.customerTypeCon,
    required this.schoolNameCon,
    required this.positionCon,
    required this.requestCon,
    required this.noteCon,
  });
  final SelectBloc<int> genderBloc;
  final SelectBloc<int> cityBloc;
  final SelectBloc<int> wardBloc;
  final SelectBloc<int> areaBloc;
  final SelectBloc<int> codeBloc;

  final GlobalKey<FormState> formKey;
  final TextEditingController fullNameCon;
  final TextEditingController birthDayCon;
  final TextEditingController phoneCon;
  final TextEditingController emailCon;
  final TextEditingController customerTypeCon;
  final TextEditingController schoolNameCon;
  final TextEditingController positionCon;
  final TextEditingController requestCon;
  final TextEditingController noteCon;

  @override
  Widget build(BuildContext context) {
    return Form(
      key: formKey,
      child: Column(
        spacing: 20.h,
        children: [
          TitleAndField(title: "Số điện thoại", controller: phoneCon),
          TitleAndField(title: "Họ và tên", controller: fullNameCon),

          TitleAndField(
            title: "Giới tính",
            field: SelectDropdownField(
              label: "Giới tính",
              hintText: "Giới tính",
              items: {1: 'Nam', 2: 'Nữ'},
              validatorText: "Vui lòng chọn giới tính",
              bloc: genderBloc,
            ),
          ),

          TitleAndField(
            title: 'Ngày sinh',
            field: CustomInputField(
              controller: birthDayCon,
              hintText: 'Ngày sinh',
              readOnly: true,
              onTap: () async => await _onPickDate(context),
              suffixIcon: Icon(Icons.edit_calendar, size: 22.sp),
            ),
          ),

          TitleAndField(
            title: "Email",
            field: CustomInputField(
              controller: emailCon,
              hintText: 'Email',
              keyboardType: TextInputType.emailAddress,
              validator: (val) {
                final regex = RegExp(
                  r"^[a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+",
                );
                if (!regex.hasMatch(val ?? "")) {
                  return 'Email không đúng định dạng';
                }
                return null;
              },
            ),
          ),

          TitleAndField(title: "Loại khách hàng", controller: customerTypeCon),

          Divider(
            color: BorderColors.borderSeparatorNonOpaque,
            thickness: 0.5.h,
          ),

          TitleAndField(
            title: "Thành phố",
            field: SelectDropdownField(
              label: "Thành phố",
              hintText: "Thành phố",
              items: {1: 'TPHCM', 2: 'Hà Nội'},
              validatorText: "Vui lòng chọn thành phố",
              bloc: cityBloc,
            ),
          ),

          TitleAndField(
            title: "Phường",
            field: SelectDropdownField(
              label: "Phường",
              hintText: "Phường",
              items: {1: 'Phường 1', 2: 'Phường 2'},
              validatorText: "Vui lòng chọn phường",
              bloc: wardBloc,
            ),
          ),

          TitleAndField(
            title: "Khu vực",
            field: SelectDropdownField(
              label: "Khu vực",
              hintText: "Khu vực",
              items: {1: 'Khu A', 2: 'Khu B'},
              validatorText: "Vui lòng chọn khu vực",
              bloc: areaBloc,
            ),
          ),

          TitleAndField(
            title: "Mã đơn vị",
            field: SelectDropdownField(
              label: "Mã đơn vị",
              hintText: "Mã đơn vị",
              items: {1: 'Mã 1', 2: 'Mã 2'},
              validatorText: "Vui lòng chọn mã đơn vị",
              bloc: codeBloc,
            ),
          ),

          TitleAndField(title: "Tên trường", controller: schoolNameCon),
          TitleAndField(title: "Chức vụ", controller: positionCon),

          Divider(
            color: BorderColors.borderSeparatorNonOpaque,
            thickness: 0.5.h,
          ),

          TitleAndField(title: "Yêu cầu khách hàng", maxLines: 3),
          TitleAndField(title: "Ghi chú khách hàng", maxLines: 3),

          CustomAdaptiveButton(
            onPressed: () {
              context.push("/order/new-order-step2");
            },
            text: "Lưu",
            width: double.infinity,
            textColor: TextColors.textButtonPrimary,
          ),
        ],
      ),
    );
  }

  Future<void> _onPickDate(BuildContext context) async {
    final pickedDate = await pickDate(
      context: context,
      lastDate: DateTime.now(),
      firstDate: DateTime(1900),
      initialDate: birthDayCon.text.isNotEmpty
          ? DateFormat('dd/MM/yyyy').parse(birthDayCon.text.trim())
          : null,
    );
    if (pickedDate != null) {
      birthDayCon.value = TextEditingValue(
        text: DateFormat('dd/MM/yyyy').format(pickedDate),
      );
    }
  }
}
