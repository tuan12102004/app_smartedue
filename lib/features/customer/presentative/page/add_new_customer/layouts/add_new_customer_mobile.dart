import 'dart:io';
import 'package:app_smartedu_3220/common/extensions/cus_extention.dart';
import 'package:app_smartedu_3220/common/widgets/custom_dropdown.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../../../../common/blocs/select/select_bloc.dart';
import '../../../../../../../common/enums/gender.dart';
import '../../../../../../../common/widgets/custom_adaptive_button.dart';
import '../../../../../../../common/widgets/custom_input_field.dart';
import '../../../../../../../core/consts/app_colors.dart';
import '../../customer_edit_info/components/birthday_field.dart';
import '../../customer_edit_info/widget/select_field.dart';
import '../../customer_edit_info/widget/title_and_input.dart';
import '../components/appbar_add_new_customer.dart';
import '../components/avatar_add_new_customer.dart';

class AddNewCustomerModel extends StatefulWidget {
  const AddNewCustomerModel({super.key});

  @override
  State<AddNewCustomerModel> createState() => _AddNewCustomerModelState();
}

class _AddNewCustomerModelState extends State<AddNewCustomerModel> {
  late final SelectBloc<int> _genderBloc = SelectBloc<int>();
  late final SelectBloc<int> _cityBloc = SelectBloc<int>();
  late final SelectBloc<int> _unitBloc = SelectBloc<int>();
  late final SelectBloc<int> _wardBloc = SelectBloc<int>();
  late final SelectBloc<int> _areaBloc = SelectBloc<int>();
  late final SelectBloc<File> _avatarBloc = SelectBloc<File>();

  final TextEditingController _birthDayCon = TextEditingController();
  final TextEditingController _nameCon = TextEditingController();
  final TextEditingController _emailCon = TextEditingController();
  final TextEditingController _phoneCon = TextEditingController();
  final TextEditingController _customerTypeCon = TextEditingController();
  final TextEditingController _wardCon = TextEditingController();
  final TextEditingController _positionCon = TextEditingController();
  final TextEditingController _cusRequestCon = TextEditingController();
  final TextEditingController _noteCon = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _genderBloc.close();
    _nameCon.dispose();
    _emailCon.dispose();
    _phoneCon.dispose();
    _birthDayCon.dispose();
    _customerTypeCon.dispose();
    _wardCon.dispose();
    _positionCon.dispose();
    _cusRequestCon.dispose();
    _noteCon.dispose();
    _cityBloc.close();
    _unitBloc.close();
    _wardBloc.close();
    _areaBloc.close();
    _avatarBloc.close();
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
        BlocProvider.value(value: _avatarBloc),
      ],
      child: Scaffold(
        appBar: const AppbarAddNewCustomer(),
        body: SafeArea(
          child: ListView(
            children: [
              AvatarAddNewCustomer(bloc: _avatarBloc),
              Padding(
                padding: EdgeInsets.only(left: 16.w, right: 16.w),
                child: Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      TitleAndContentPrimary(
                        title: 'Họ và tên',
                        input: CustomInputField(
                          controller: _nameCon,
                          hintText: 'Họ và tên',
                          keyboardType: TextInputType.name,
                        ),
                      ),
                      BlocBuilder<SelectBloc<int>, SelectState<int>>(
                        builder: (context, state) {
                          final selectedIndex = state.value;
                          return TitleAndContentPrimary(
                            title: 'Giới tính',
                            input: CustomDropdown<int>(
                              value: selectedIndex,
                              items: Gender.values.asMap().map((index, gender) {
                                return MapEntry(index, gender.label);
                              }),
                              hintStyle: Theme.of(context).textTheme.bodyMedium!
                                  .copyWith(
                                    color: TextColors.textDefaultTertiary,
                                    fontSize: 17.sp,
                                    fontWeight: FontWeight.w400,
                                  ),
                              hintText: 'giới tính',
                              onChanged: (value) {
                                if (value != null) {
                                  context.read<SelectBloc<int>>().add(
                                    Select(value: value),
                                  );
                                }
                              },
                            ),
                          );
                        },
                      ),
                      BirthdayField(controller: _birthDayCon),
                      TitleAndContentPrimary(
                        title: 'Email',
                        input: CustomInputField(
                          controller: _emailCon,
                          hintText: 'Email',
                          keyboardType: TextInputType.emailAddress,
                        ),
                      ),
                      TitleAndContentPrimary(
                        title: 'Số điện thoại',
                        input: CustomInputField(
                          controller: _phoneCon,
                          hintText: 'Số điện thoại',
                          keyboardType: TextInputType.phone,
                        ),
                      ),
                      TitleAndContentPrimary(
                        title: 'Loại khách hàng',
                        input: CustomInputField(
                          controller: _customerTypeCon,
                          hintText: 'Loại khách hàng',
                          keyboardType: TextInputType.text,
                        ),
                      ),
                      Divider(
                        thickness: 0.5,
                        color: BorderColors.borderSeparatorNonOpaque,
                        height: 0.5.h,
                      ),
                      SizedBox(height: 16.h),
                      SelectField<int>(
                        title: 'Thành phố',
                        bloc: _cityBloc,
                        items: {0: 'Hồ Chí Minh', 1: 'Hà Nội', 2: 'Đà Nẵng'},
                        hint: 'Thành phố',
                      ),
                      SelectField<int>(
                        title: 'Phường',
                        bloc: _wardBloc,
                        items: {
                          0: 'Phường 1',
                          1: 'Phường 2',
                          2: 'Phường 3',
                          3: 'Phường 4',
                        },
                        hint: 'phường',
                      ),
                      SelectField<int>(
                        title: 'Khu vực',
                        bloc: _areaBloc,
                        items: {0: 'Khu vực 1', 1: 'Khu vực 2', 2: 'Khu vực 3'},
                        hint: 'khu vực',
                      ),
                      SelectField<int>(
                        title: 'Mã đơn vị',
                        bloc: _unitBloc,
                        items: {0: 'ĐV001', 1: 'ĐV002'},
                        hint: 'mã đơn vị',
                      ),
                      TitleAndContentPrimary(
                        title: 'Tên trường',
                        input: CustomInputField(
                          hintText: 'Tên trường',
                          keyboardType: TextInputType.text,
                        ),
                      ),
                      TitleAndContentPrimary(
                        title: 'Chức vụ',
                        input: CustomInputField(
                          hintText: 'Chức vụ',
                          keyboardType: TextInputType.text,
                        ),
                      ),
                      Divider(
                        thickness: 0.5,
                        color: BorderColors.borderSeparatorNonOpaque,
                        height: 0.5.h,
                      ),
                      SizedBox(height: 16.h),
                      TitleAndContentPrimary(
                        title: 'Yêu cầu khách hàng',
                        input: CustomInputField(
                          maxLines: null,
                          hintText: 'Yêu cầu khách hàng',
                          keyboardType: TextInputType.multiline,
                        ),
                      ),
                      TitleAndContentPrimary(
                        title: 'Ghi chú khách hàng',
                        input: CustomInputField(
                          hintText: 'Ghi chú khách hàng',
                          keyboardType: TextInputType.multiline,
                          maxLines: null,
                        ),
                      ),
                      CustomAdaptiveButton(
                        text: 'Cập nhật',
                        textColor: TextColors.textButtonPrimary,
                        width: 361.w,
                        height: 50.h,
                        onPressed: () {
                          if (_formKey.currentState!.validate()) {
                            debugPrint('✅ Form hợp lệ');
                            context.pop();
                          } else {
                            debugPrint('❌ Form chưa hợp lệ');
                          }
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
