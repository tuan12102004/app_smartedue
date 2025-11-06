import 'dart:io';
import 'package:app_smartedu_3220/common/extensions/cus_extention.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../../../common/blocs/select/select_bloc.dart';
import '../../../../../../common/enums/gender.dart';
import '../../../../../../common/widgets/custom_adaptive_button.dart';
import '../../../../../../common/widgets/custom_input_field.dart';
import '../../../../../../common/widgets/custom_dropdown.dart';
import '../../../../../../core/consts/app_colors.dart';
import '../components/appbar_customer_edit.dart';
import '../components/avatar_customer_edit.dart';
import '../../../widget/birthday_field.dart';
import '../../../widget/select_field.dart';
import '../../../widget/title_and_input_cus.dart';

class CustomerEditMobile extends StatefulWidget {
  final int id;
  final String? name;
  final String? email;
  final String? phone;
  final String? birthday;
  final String? customerType;
  final String? gender;
  final String? city;
  final String? ward;
  final String? area;
  final String? unit;
  final String? school;
  final String? position;
  final String? request;
  final String? note;

  const CustomerEditMobile({
    super.key,
    required this.id,
    this.name,
    this.email,
    this.phone,
    this.birthday,
    this.customerType,
    this.gender,
    this.city,
    this.ward,
    this.area,
    this.unit,
    this.school,
    this.position,
    this.request,
    this.note,
  });

  @override
  State<CustomerEditMobile> createState() => _CustomerEditMobileState();
}

class _CustomerEditMobileState extends State<CustomerEditMobile> {
  late final SelectBloc<int> _genderBloc = SelectBloc<int>();
  late final SelectBloc<int> _cityBloc = SelectBloc<int>();
  late final SelectBloc<int> _unitBloc = SelectBloc<int>();
  late final SelectBloc<int> _wardBloc = SelectBloc<int>();
  late final SelectBloc<int> _areaBloc = SelectBloc<int>();
  late final SelectBloc<File> _avatarBloc = SelectBloc<File>();


  final TextEditingController _nameCon = TextEditingController();
  final TextEditingController _emailCon = TextEditingController();
  final TextEditingController _phoneCon = TextEditingController();
  final TextEditingController _birthDayCon = TextEditingController();
  final TextEditingController _customerTypeCon = TextEditingController();
  final TextEditingController _schoolCon = TextEditingController();
  final TextEditingController _positionCon = TextEditingController();
  final TextEditingController _cusRequestCon = TextEditingController();
  final TextEditingController _noteCon = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();

    // Gán dữ liệu từ constructor vào controller
    _nameCon.text = widget.name ?? '';
    _emailCon.text = widget.email ?? '';
    _phoneCon.text = widget.phone ?? '';
    _birthDayCon.text = widget.birthday ?? '';
    _customerTypeCon.text = widget.customerType ?? '';
    _schoolCon.text = widget.school ?? '';
    _positionCon.text = widget.position ?? '';
    _cusRequestCon.text = widget.request ?? '';
    _noteCon.text = widget.note ?? '';

    // Set giới tính
    final selectedGender = GenderX.fromLabel(widget.gender);
    if (selectedGender != null) {
      _genderBloc.add(Select(value: Gender.values.indexOf(selectedGender)));
    }

    // Set Thành phố
    switch (widget.city) {
      case 'Hồ Chí Minh':
        _cityBloc.add(Select(value: 0));
        break;
      case 'Hà Nội':
        _cityBloc.add(Select(value: 1));
        break;
      case 'Đà Nẵng':
        _cityBloc.add(Select(value: 2));
        break;
    }

    // Set Đơn vị
    switch (widget.unit) {
      case '098':
        _unitBloc.add(Select(value: 0));
        break;
      case '110':
        _unitBloc.add(Select(value: 1));
        break;
    }

    // Set Phường
    switch (widget.ward) {
      case '8':
        _wardBloc.add(Select(value: 0));
        break;
      case '9':
        _wardBloc.add(Select(value: 1));
        break;
      case '10':
        _wardBloc.add(Select(value: 2));
        break;
    }
    // Set Khu vực
    switch (widget.area) {
      case 'Tân Định':
        _areaBloc.add(Select(value: 0));
        break;
      case 'Bình Định':
        _areaBloc.add(Select(value: 1));
        break;
      case 'ĐakLak':
        _areaBloc.add(Select(value: 2));
        break;
    }
  }

  @override
  void dispose() {
    _genderBloc.close();
    _cityBloc.close();
    _unitBloc.close();
    _wardBloc.close();
    _areaBloc.close();
    _avatarBloc.close();

    _nameCon.dispose();
    _emailCon.dispose();
    _phoneCon.dispose();
    _birthDayCon.dispose();
    _customerTypeCon.dispose();
    _schoolCon.dispose();
    _positionCon.dispose();
    _cusRequestCon.dispose();
    _noteCon.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider.value(value: _genderBloc),
        BlocProvider.value(value: _cityBloc),
        BlocProvider.value(value: _unitBloc),
        BlocProvider.value(value: _wardBloc),
        BlocProvider.value(value: _areaBloc),
      ],
      child: Scaffold(
        appBar: const AppbarCustomerEdit(),
        body: SafeArea(
          child: ListView(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
            children: [
              AvatarCustomerEdit(bloc: _avatarBloc,),
              Form(
                key: _formKey,
                child: Column(
                  children: [
                    TitleAndContentCus(
                      title: 'Họ và tên',
                      input: CustomInputField(
                        controller: _nameCon,
                        hintText: 'Họ và tên',
                        keyboardType: TextInputType.name,
                      ),
                    ),
                    BlocBuilder<SelectBloc<int>, SelectState<int>>(
                      bloc: _genderBloc,
                      builder: (context, state) {
                        return TitleAndContentCus(
                          title: 'Giới tính',
                          input: CustomDropdown<int>(
                            value: state.value,
                            items: Gender.values.asMap().map(
                              (i, g) => MapEntry(i, g.label),
                            ),
                            hintText: 'Giới tính',
                            onChanged: (value) {
                              if (value != null) {
                                _genderBloc.add(Select(value: value));
                              }
                            },
                          ),
                        );
                      },
                    ),
                    BirthdayField(controller: _birthDayCon),
                    TitleAndContentCus(
                      title: 'Email',
                      input: CustomInputField(controller: _emailCon, hintText: 'Email',),
                    ),
                    TitleAndContentCus(
                      title: 'Số điện thoại',
                      input: CustomInputField(controller: _phoneCon, hintText: 'Số điện thoại',),
                    ),
                    TitleAndContentCus(
                      title: 'Loại khách hàng',
                      input: CustomInputField(controller: _customerTypeCon, hintText: 'Loại khách hàng',),
                    ),
                    Divider(
                      thickness: 0.5,
                      color: BorderColors.borderSeparatorNonOpaque,
                      height: 0.5.h,
                    ),
                    SizedBox(height: 16.h,),
                    SelectField<int>(
                      title: 'Thành phố',
                      bloc: _cityBloc,
                      items: {0: 'Hồ Chí Minh', 1: 'Hà Nội', 2: 'Đà Nẵng'},
                      hint: 'Thành phố',
                    ),
                    SelectField<int>(
                      title: 'Phường',
                      bloc: _wardBloc,
                      items: {0: '8', 1: '9', 2: '10'},
                      hint: 'Phường',
                    ),
                    SelectField<int>(
                      title: 'Khu vực',
                      bloc: _areaBloc,
                      items: {0: 'Tân Định', 1: 'Bình Định', 2: 'ĐakLak'},
                      hint: 'Khu vực',
                    ),
                    SelectField<int>(
                      title: 'Mã đơn vị',
                      bloc: _unitBloc,
                      items: {0: '098', 1: '110'},
                      hint: 'Mã đơn vị',
                    ),
                    TitleAndContentCus(
                      title: 'Tên trường',
                      input: CustomInputField(controller: _schoolCon , hintText: 'Tên trường',),
                    ),
                    TitleAndContentCus(
                      title: 'Chức vụ',
                      input: CustomInputField(controller: _positionCon, hintText: 'Chức vụ',),
                    ),
                    Divider(
                      thickness: 0.5,
                      color: BorderColors.borderSeparatorNonOpaque,
                      height: 0.5.h,
                    ),
                    SizedBox(height: 16.h,),
                    TitleAndContentCus(
                      title: 'Yêu cầu khách hàng',
                      input: CustomInputField(
                        controller: _cusRequestCon,
                        maxLines: null,
                        hintText: 'Yêu cầu khách hàng',
                      ),
                    ),
                    TitleAndContentCus(
                      title: 'Ghi chú khách hàng',
                      input: CustomInputField(
                        controller: _noteCon,
                        maxLines: null,
                        hintText: 'Ghi chú khách hàng',
                      ),
                    ),
                    CustomAdaptiveButton(
                      height: 50.h,
                      width: 361.w,
                      text: 'Cập nhật',
                      textColor: TextColors.textButtonPrimary,
                      onPressed: () {
                        if (_formKey.currentState!.validate()) {
                          context.pop();
                        }
                      },
                    ),
                    SizedBox(height: 16.h,)
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
