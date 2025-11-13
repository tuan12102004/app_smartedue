import 'dart:io';
import 'package:app_smartedu_3220/common/extensions/cus_extention.dart';
import 'package:app_smartedu_3220/features/customer/domain/entites/customer_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:toastification/toastification.dart';
import '../../../../../../common/blocs/dialog_observer/dialog_observer_bloc.dart';
import '../../../../../../common/blocs/select/select_bloc.dart';
import '../../../../../../common/enums/customer_type.dart';
import '../../../../../../common/enums/gender.dart';
import '../../../../../../common/extensions/cus_type_extension.dart';
import '../../../../../../common/widgets/custom_adaptive_button.dart';
import '../../../../../../common/widgets/custom_input_field.dart';
import '../../../../../../common/widgets/custom_dropdown.dart';
import '../../../../../../common/widgets/custom_ok_dialog.dart';
import '../../../../../../core/consts/app_colors.dart';
import '../../../../../../core/di/service_locator.dart';
import '../../../../../../core/utils/util_methods.dart';
import '../../../bloc/customer_bloc.dart';
import '../components/appbar_customer_edit.dart';
import '../components/avatar_customer_edit.dart';
import '../../../widget/birthday_field.dart';
import '../../../widget/select_field.dart';
import '../../../widget/title_and_input_cus.dart';

class CustomerEditMobile extends StatefulWidget {
  final CustomerEntity customer;

  const CustomerEditMobile({super.key, required this.customer});

  @override
  State<CustomerEditMobile> createState() => _CustomerEditMobileState();
}

class _CustomerEditMobileState extends State<CustomerEditMobile> {
  // Bloc
  late final SelectBloc<int> _genderBloc = SelectBloc<int>();
  late final SelectBloc<int?> _cityBloc = SelectBloc<int?>();
  late final SelectBloc<int?> _schoolBloc = SelectBloc<int?>();
  late final SelectBloc<int?> _wardBloc = SelectBloc<int?>();
  late final SelectBloc<int?> _areaBloc = SelectBloc<int?>();
  late final SelectBloc<String?> _customerTypeBloc = SelectBloc<String?>();
  late final SelectBloc<File?> _avatarBloc = SelectBloc<File?>();
  String? _oldAvatarUrl;

  // Controller
  final TextEditingController _nameCon = TextEditingController();
  final TextEditingController _emailCon = TextEditingController();
  final TextEditingController _phoneCon = TextEditingController();
  final TextEditingController _birthDayCon = TextEditingController();
  final TextEditingController _unitCodeCon = TextEditingController();
  final TextEditingController _positionCon = TextEditingController();
  final TextEditingController _cusRequestCon = TextEditingController();
  final TextEditingController _noteCon = TextEditingController();

  final _formKey = GlobalKey<FormState>();
  late final CustomerBloc _customerBloc;

  @override
  @override
  void initState() {
    super.initState();

    final customer = widget.customer;

    _customerBloc = sl<CustomerBloc>();
    _oldAvatarUrl = customer.avatar;
    _avatarBloc.add(Select(value: null));

    // Khởi tạo các TextEditingController
    _nameCon.text = customer.fullname ?? '';
    _emailCon.text = customer.email ?? '';
    _phoneCon.text = customer.phone ?? '';
    _birthDayCon.text = customer.birthday ?? '';
    _unitCodeCon.text = customer.unitCode ?? '';
    _positionCon.text = customer.position ?? '';
    _cusRequestCon.text = customer.customerRequirements ?? '';
    _noteCon.text = customer.notes ?? '';

    // Fetch dữ liệu phụ
    _customerBloc.add(FetchProvinces());
    _customerBloc.add(FetchWards(provinceId: customer.provinceId ?? 0));
    _customerBloc.add(FetchAreas(limit: 10, page: 1));
    _customerBloc.add(FetchSchools(limit: 10, page: 1));

    // Set giá trị gender
    final selectedGender = GenderX.fromValue(customer.gender) ?? Gender.other;
    _genderBloc.add(Select(value: selectedGender.value));

    // Set các SelectBloc khác
    _cityBloc.add(Select(value: customer.provinceId));
    _wardBloc.add(Select(value: customer.wardId));
    _areaBloc.add(Select(value: customer.areaId));
    _schoolBloc.add(Select(value: customer.schoolId));

    // Lấy customerType hợp lệ hoặc fallback sang customerTypeChange
    final customerTypeValue =
        CustomerTypeX.fromValue(widget.customer.customerType)?.name ??
        widget.customer.customerTypeChange;
    // Gửi giá trị vào bloc
    _customerTypeBloc.add(Select<String?>(value: customerTypeValue));
  }

  @override
  void dispose() {
    _genderBloc.close();
    _cityBloc.close();
    _schoolBloc.close();
    _wardBloc.close();
    _areaBloc.close();
    _avatarBloc.close();
    _customerTypeBloc.close();

    _nameCon.dispose();
    _emailCon.dispose();
    _phoneCon.dispose();
    _birthDayCon.dispose();
    _unitCodeCon.dispose();
    _positionCon.dispose();
    _cusRequestCon.dispose();
    _noteCon.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final TextStyle hintTextStyle = Theme.of(context).textTheme.bodyMedium!
        .copyWith(
          color: TextColors.textDefaultTertiary,
          fontSize: 17.sp,
          fontWeight: FontWeight.w400,
        );
    return MultiBlocProvider(
      providers: [
        BlocProvider.value(value: _genderBloc),
        BlocProvider.value(value: _cityBloc),
        BlocProvider.value(value: _schoolBloc),
        BlocProvider.value(value: _wardBloc),
        BlocProvider.value(value: _areaBloc),
        BlocProvider.value(value: _customerBloc),
      ],
      child: BlocListener<CustomerBloc, CustomerState>(
        listener: _onListenToTheEventWhenUpdateSuccess,
        child: Scaffold(
          appBar: const AppbarCustomerEdit(),
          body: SafeArea(
            child: ListView(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
              children: [
                AvatarCustomerEdit(
                  bloc: _avatarBloc,
                  imageUrl: _oldAvatarUrl ?? "chưa có",
                ),
                Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      TitleAndContentCus(
                        title: 'Họ và tên',
                        input: CustomInputField(
                          controller: _nameCon,
                          hintText: 'Họ và tên',
                          hintStyle: hintTextStyle,
                          keyboardType: TextInputType.name,
                        ),
                      ),
                      BlocBuilder<SelectBloc<int>, SelectState<int>>(
                        bloc: _genderBloc,
                        builder: (context, state) => TitleAndContentCus(
                          title: 'Giới tính',
                          input: CustomDropdown<int>(
                            value: _genderBloc.state.value,
                            items: {
                              for (final g in Gender.values) g.value: g.label,
                            },
                            hintText: 'Giới tính',
                            onChanged: (value) {
                              if (value != null) {
                                _genderBloc.add(Select(value: value));
                              }
                            },
                          ),
                        ),
                      ),
                      BirthdayField(controller: _birthDayCon),
                      TitleAndContentCus(
                        title: 'Email',
                        input: CustomInputField(
                          controller: _emailCon,
                          hintStyle: hintTextStyle,
                          hintText: 'Email',
                          validator: (value) {
                            final regex = RegExp(r'^[\w.+-]+@gmail\.com$');
                            if (!regex.hasMatch(value ?? '')) {
                              return 'Email phải có định dạng hợp lệ';
                            }
                            return null;
                          },
                        ),
                      ),
                      TitleAndContentCus(
                        title: 'Số điện thoại',
                        input: CustomInputField(
                          controller: _phoneCon,
                          hintStyle: hintTextStyle,
                          hintText: 'Số điện thoại',
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Vui lòng nhập số điện thoại';
                            }
                            final pattern = RegExp(
                              r'^09\d{8}$',
                            ); // bắt đầu 09, tổng 10 số
                            if (!pattern.hasMatch(value)) {
                              return 'Số điện thoại không hợp lệ';
                            }
                            return null; // hợp lệ
                          },
                        ),
                      ),
                      SelectField<String?>(
                        title: 'Loại khách hàng',
                        bloc: _customerTypeBloc,
                        items: {
                          for (final type in CustomerType.values)
                            type.value: type.value,
                        },
                        value: _customerTypeBloc.state.value,
                        hint: 'Loại khách hàng',
                        onChanged: (val) {
                          _customerTypeBloc.add(Select(value: val));
                        },
                      ),
                      const Divider(thickness: 0.5),
                      SizedBox(height: 16.h),
                      // Dropdown Thành phố
                      BlocBuilder<CustomerBloc, CustomerState>(
                        builder: (context, state) {
                          final items = {
                            for (final p in state.provinces) p.id!: p.name!,
                          };
                          final currentValue =
                              items.containsKey(_cityBloc.state.value)
                              ? _cityBloc.state.value
                              : null;

                          return SelectField<int?>(
                            title: 'Thành phố',
                            bloc: _cityBloc,
                            items: items,
                            value: currentValue,
                            hint: 'Thành phố',
                            onChanged: (val) {
                              if (val != null) {
                                _cityBloc.add(Select(value: val));
                                _customerBloc.add(FetchWards(provinceId: val));
                              }
                            },
                          );
                        },
                      ),

                      // Dropdown Phường
                      BlocBuilder<CustomerBloc, CustomerState>(
                        builder: (context, state) {
                          final items = state.wards.isNotEmpty
                              ? {for (final w in state.wards) w.id!: w.name!}
                              : {0: 'Vui lòng chọn thành phố'};
                          final currentValue =
                              items.containsKey(_wardBloc.state.value)
                              ? _wardBloc.state.value
                              : null;

                          return SelectField<int?>(
                            title: 'Phường',
                            bloc: _wardBloc,
                            items: items,
                            value: currentValue,
                            hint: 'Phường',
                            onChanged: (val) {
                              if (val != null) {
                                _wardBloc.add(Select(value: val));
                              }
                            },
                          );
                        },
                      ),

                      // Dropdown Khu vực
                      BlocBuilder<CustomerBloc, CustomerState>(
                        builder: (context, state) {
                          final items = {
                            for (final a in state.areas) a.id!: a.name!,
                          };
                          final currentValue =
                              items.containsKey(_areaBloc.state.value)
                              ? _areaBloc.state.value
                              : null;

                          return SelectField<int?>(
                            title: 'Khu vực',
                            bloc: _areaBloc,
                            items: items,
                            value: currentValue,
                            hint: 'Khu vực',
                            onChanged: (val) {
                              if (val != null) {
                                setState(() {
                                  _areaBloc.add(Select(value: val));
                                });
                              }
                            },
                          );
                        },
                      ),
                      TitleAndContentCus(
                        title: 'Mã đơn vị',
                        input: CustomInputField(
                          controller: _unitCodeCon,
                          hintText: 'Mã đơn vị',
                          keyboardType: TextInputType.text,
                        ),
                      ),
                      BlocBuilder<CustomerBloc, CustomerState>(
                        builder: (context, state) {
                          final items = {
                            for (final s in state.schools) s.id!: s.name!,
                          };
                          final currentValue =
                              items.containsKey(_schoolBloc.state.value)
                              ? _schoolBloc.state.value
                              : null;
                          return SelectField<int?>(
                            title: 'Tên Trường',
                            bloc: _schoolBloc,
                            items: items,
                            maxHeightDropdownSize: false,
                            value: currentValue,
                            hint: 'Tên Trường',
                            onChanged: (val) {
                              if (val != null) {
                                setState(() {
                                  _schoolBloc.add(Select(value: val));
                                });
                              }
                            },
                          );
                        },
                      ),
                      TitleAndContentCus(
                        title: 'Chức vụ',
                        input: CustomInputField(
                          controller: _positionCon,
                          hintText: 'Chức vụ',
                          hintStyle: hintTextStyle,
                        ),
                      ),
                      const Divider(thickness: 0.5),
                      SizedBox(height: 16.h),
                      TitleAndContentCus(
                        title: 'Yêu cầu khách hàng',
                        input: CustomInputField(
                          controller: _cusRequestCon,
                          hintStyle: hintTextStyle,
                          hintText: 'Yêu cầu khách hàng',
                          maxLines: null,
                          isIgnoreValidate: true,
                        ),
                      ),
                      TitleAndContentCus(
                        title: 'Ghi chú khách hàng',
                        input: CustomInputField(
                          controller: _noteCon,
                          hintText: 'Ghi chú khách hàng',
                          hintStyle: hintTextStyle,
                          maxLines: null,
                          isIgnoreValidate: true,
                        ),
                      ),
                      CustomAdaptiveButton(
                        height: 50.h,
                        width: 361.w,
                        text: 'Cập nhật',
                        textColor: TextColors.textButtonPrimary,
                        onPressed: () {
                          if (!_formKey.currentState!.validate()) return;
                          if (!_validateRequiredFields(context)) return;

                          final email = _emailCon.text.trim();
                          final phone = _phoneCon.text.trim();

                          // ✅ So sánh xem người dùng có sửa email / phone không
                          final isEmailChanged = email != widget.customer.email;
                          final isPhoneChanged = phone != widget.customer.phone;
                          // ✅ Nếu có thay đổi email hoặc phone → check trùng
                          if (isEmailChanged || isPhoneChanged) {
                            _customerBloc.add(
                              CustomerEvent.checkEmailPhone(
                                email: isEmailChanged ? email : null,
                                phone: isPhoneChanged ? phone : null,
                                type: 'customer',
                              ),
                            );
                          } else {
                            _dispatchUpdateCustomer(context);
                          }
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _onListenToTheEventWhenUpdateSuccess(
    BuildContext context,
    CustomerState state,
  ) {
    if (state.isLoading) {
      showAppLoading(context);
      return;
    }
    // 2️⃣ Nếu có lỗi
    if (state.failure != null) {
      if (context.mounted &&
          sl<DialogObserverBloc>().state.dialogQuantity > 0) {
        context.pop();
      }
      showAppToast(
        context,
        des: state.failure!.err,
        type: ToastificationType.error,
      );
      return;
    }
    // 3️⃣ Xử lý check email/phone
    final status = state.emailPhoneStatus;
    final email = _emailCon.text.trim();
    final phone = _phoneCon.text.trim();
    final isEmailChanged = email != widget.customer.email;
    final isPhoneChanged = phone != widget.customer.phone;

    if (status != null) {
      if (status.emailExists && isEmailChanged) {
        showAppErrorToast(context, des: 'Email đã tồn tại');
        _customerBloc.add(CustomerEvent.resetEmailPhoneStatus());
        return;
      }
      if (status.phoneExists && isPhoneChanged) {
        showAppErrorToast(context, des: 'Số điện thoại đã tồn tại');
        _customerBloc.add(CustomerEvent.resetEmailPhoneStatus());
        return;
      }
      // Nếu email & phone ok → dispatch update profile
      if (!status.emailExists &&
          !status.phoneExists &&
          !state.updateCustomerSuccess) {
        if (sl<DialogObserverBloc>().state.dialogQuantity > 0) {
          context.pop();
        }
        _dispatchUpdateCustomer(context);
        _customerBloc.add(CustomerEvent.resetEmailPhoneStatus());
        return;
      }
    }
    // 4️⃣ Nếu update profile thành công → show success dialog
    if (state.updateCustomerSuccess && context.mounted) {
      if (sl<DialogObserverBloc>().state.dialogQuantity > 0) {
        context.pop();
      }
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (_) => CustomOkDialog(
          title: 'Thành công',
          content: 'Sửa thành công!',
          confirmText: 'Đóng',
          confirmColor: Colors.green,
          onConfirm: () {
            if (!context.mounted) return;
            context.pop('update-success');
            if (isEmailChanged || isPhoneChanged) {
              context.pop('update-success');
            }
          },
        ),
      );
    }
  }

  void _dispatchUpdateCustomer(BuildContext context) {
    final birthday = DateFormat(
      'yyyy-MM-dd',
    ).format(DateFormat('dd/MM/yyyy').parse(_birthDayCon.text.trim()));
    final selectedGender =
        GenderX.fromValue(_genderBloc.state.value) ?? Gender.other;
    final genderValue = selectedGender.value;

    _customerBloc.add(
      CustomerEvent.updateProfileCustomer(
        id: widget.customer.id ?? 0,
        fullname: _nameCon.text.trim(),
        birthday: birthday,
        gender: genderValue,
        phone: _phoneCon.text.trim(),
        email: _emailCon.text.trim(),
        position: _positionCon.text.trim(),
        notes: _noteCon.text.trim(),
        customerRequirements: _cusRequestCon.text.trim(),
        wardId: _wardBloc.state.value!,
        provinceId: _cityBloc.state.value!,
        areaId: _areaBloc.state.value!,
        schoolId: _schoolBloc.state.value!,
        avatar: _avatarBloc.state.value,
        oldAvatar: _oldAvatarUrl,
        customerType: _customerTypeBloc.state.value!,
        unitCode: _unitCodeCon.text.trim(),
        customerTypeChange: _customerTypeBloc.state.value!,
      ),
    );
  }

  bool _validateRequiredFields(BuildContext context) {
    final gender = _genderBloc.state.value;
    final school = _schoolBloc.state.value;
    final area = _areaBloc.state.value;
    final city = _cityBloc.state.value;
    final ward = _wardBloc.state.value;
    final cusType = _customerTypeBloc.state.value;
    final birthday = _birthDayCon.text.trim();

    if (school == null) {
      showAppToast(context, des: 'Vui lòng chọn trường học');
      return false;
    }
    if (area == null) {
      showAppToast(context, des: 'Vui lòng chọn khu vực');
      return false;
    }
    if (city == null) {
      showAppToast(context, des: 'Vui lòng chọn thành phố');
      return false;
    }
    if (ward == null) {
      showAppToast(context, des: 'Vui lòng chọn phường/xã');
      return false;
    }
    if (gender == null) {
      showAppToast(context, des: 'Vui lòng chọn giới tính');
      return false;
    }
    if (cusType == null) {
      showAppToast(context, des: 'Vui lòng chọn loại khách hàng');
      return false;
    }
    if (birthday.isEmpty || birthday == 'N/A') {
      showAppToast(context, des: 'Vui lòng chọn ngày sinh');
      return false;
    }

    return true;
  }
}
