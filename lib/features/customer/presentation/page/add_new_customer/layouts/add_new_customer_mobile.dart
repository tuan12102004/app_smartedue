import 'dart:async';
import 'dart:io';
import 'package:app_smartedu_3220/common/extensions/cus_gender_extention.dart';
import 'package:app_smartedu_3220/common/widgets/custom_appbar.dart';
import 'package:app_smartedu_3220/common/widgets/custom_multiple_dropdown.dart';
import 'package:app_smartedu_3220/features/customer/domain/entites/customer_entity.dart';
import 'package:app_smartedu_3220/features/customer/presentation/widget/multi_select_field.dart';
import 'package:app_smartedu_3220/features/school/domain/entities/school_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:go_router/go_router.dart';
import 'package:toastification/toastification.dart';

import '../../../../../../../common/blocs/select/select_bloc.dart';
import '../../../../../../../common/enums/gender.dart';
import '../../../../../../../common/widgets/custom_adaptive_button.dart';
import '../../../../../../../common/widgets/custom_input_field.dart';
import '../../../../../../../common/widgets/custom_dropdown.dart';
import '../../../../../../../core/consts/app_colors.dart';
import '../../../../../../common/blocs/paginator/paginator_bloc.dart';
import '../../../../../../core/di/service_locator.dart';
import '../../../../../../common/blocs/dialog_observer/dialog_observer_bloc.dart';
import '../../../../../../core/services/formatter_service.dart';
import '../../../../../../core/usecase/usecase.dart';
import '../../../../../../core/utils/util_methods.dart';
import '../../../../../area/domain/etities/area_entity.dart';
import '../../../../../area/domain/usecase/get_all_area_usecase.dart';
import '../../../../../school/domain/usecase/get_all_school_usecase.dart';
import '../../../bloc/customer_bloc.dart';
import '../../../widget/birthday_field.dart';
import '../../../widget/select_field.dart';
import '../../../widget/title_and_input_cus.dart';
import '../components/appbar_add_new_customer.dart';
import '../components/avatar_add_new_customer.dart';
import '../../../widget/scroll_dropdown.dart';

class AddNewCustomerModel extends StatefulWidget {
  const AddNewCustomerModel({super.key, required this.isOrder});
  final bool isOrder;

  @override
  State<AddNewCustomerModel> createState() => _AddNewCustomerModelState();
}

class _AddNewCustomerModelState extends State<AddNewCustomerModel> {
  // ----- Bloc -----
  late final CustomerBloc _customerBloc = sl<CustomerBloc>();
  // final SelectBloc<int> _genderBloc = SelectBloc<int>();
  final SelectBloc<int?> _cityBloc = SelectBloc<int?>();
  late final PaginatorBloc<SchoolEntity, NoParam> _schoolPaginatorBloc;
  final SelectBloc<int?> _wardBloc = SelectBloc<int?>();
  final SelectBloc<int?> _areaBloc = SelectBloc<int?>();
  final SelectBloc<int?> _schoolBloc = SelectBloc<int?>();
  final SelectBloc<String?> _urlImgBloc = SelectBloc<String?>();
  late final PaginatorBloc<AreaEntity, NoParam> _areaPaginatorBloc =
      PaginatorBloc<AreaEntity, NoParam>();
  final SelectBloc<File> _avatarBloc = SelectBloc<File>();
  // final SelectBloc<int?> _customerCateBloc = SelectBloc<int?>();
  final SelectBloc<List<int>> _customerCategoriesBloc = SelectBloc<List<int>>();
  bool _isLoadingDialogShown = false;
  bool isEnabled = true;

  // ----- Controllers -----
  final _nameCon = TextEditingController();
  final _emailCon = TextEditingController();
  final _phoneCon = TextEditingController();
  final _unitCodeCon = TextEditingController();
  // final _birthDayCon = TextEditingController();
  final _positionCon = TextEditingController();
  final _cusRequestCon = TextEditingController();
  final _noteCon = TextEditingController();

  final _formKey = GlobalKey<FormState>();
  String? _phoneBeingChecked;

  // ----- Pagination -----
  final int _limit = 10;

  Timer? _phoneDebounceTimer;
  String _lastCheckedPhone = '';

  @override
  void initState() {
    super.initState();
    _loadInitialData();
    _customerBloc.add(FetchCustomerCategories());
  }

  void _checkPhoneExists(String phone) {
    if (phone.isEmpty || phone.length != 10) return;

    _phoneBeingChecked = phone;
    _customerBloc.add(
      CheckEmailPhone(email: null, phone: phone, type: "customer"),
    );
  }

  void _loadInitialData() {
    _customerBloc.add(FetchProvinces());
    _schoolPaginatorBloc = sl<PaginatorBloc<SchoolEntity, NoParam>>()
      ..add(
        LoadInitial(
          usecase: sl<GetAllSchoolUsecase>(),
          limit: _limit,
          param: NoParam(),
        ),
      );
    // Area: load trang đầu
    _areaPaginatorBloc.add(
      LoadInitial(
        usecase: sl<GetAllAreaUsecase>(),
        limit: _limit,
        param: NoParam(),
      ),
    );
  }

  Future<void> _loadMoreArea() async {
    if (_areaPaginatorBloc.state.isLastPage ||
        _areaPaginatorBloc.state.isLoadMore) {
      return;
    }

    _areaPaginatorBloc.add(
      LoadMore(
        usecase: sl<GetAllAreaUsecase>(),
        limit: _limit,
        param: NoParam(),
      ),
    );

    // đợi load xong mới cho tiếp
    await _areaPaginatorBloc.stream.firstWhere((s) => !s.isLoadMore);
  }

  Future<void> _loadMoreSchool() async {
    if (_schoolPaginatorBloc.state.isLastPage ||
        _schoolPaginatorBloc.state.isLoadMore) {
      return;
    }

    _schoolPaginatorBloc.add(
      LoadMore(
        usecase: sl<GetAllSchoolUsecase>(),
        limit: _limit,
        param: NoParam(),
      ),
    );

    // đợi load xong mới cho tiếp
    await _schoolPaginatorBloc.stream.firstWhere((s) => !s.isLoadMore);
  }

  @override
  void dispose() {
    _phoneDebounceTimer?.cancel();

    // Bloc
    // _genderBloc.close();
    _cityBloc.close();
    _wardBloc.close();
    _areaBloc.close();
    _avatarBloc.close();
    // _customerCateBloc.close();
    _customerBloc.close();
    _schoolBloc.close();
    _urlImgBloc.close();
    _customerCategoriesBloc.close();

    // Controller
    _nameCon.dispose();
    _emailCon.dispose();
    _phoneCon.dispose();
    _unitCodeCon.dispose();
    // _birthDayCon.dispose();
    _positionCon.dispose();
    _cusRequestCon.dispose();
    _noteCon.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final hintTextStyle = Theme.of(context).textTheme.bodyMedium!.copyWith(
      color: TextColors.textDefaultTertiary,
      fontSize: 17.sp,
      fontWeight: FontWeight.w400,
    );

    return MultiBlocProvider(
      providers: [
        // BlocProvider.value(value: _genderBloc),
        BlocProvider.value(value: _cityBloc),
        BlocProvider.value(value: _wardBloc),
        BlocProvider.value(value: _areaBloc),
        BlocProvider.value(value: _avatarBloc),
        // BlocProvider.value(value: _customerCateBloc),
        BlocProvider.value(value: _customerBloc),
        BlocProvider.value(value: _schoolBloc),
        BlocProvider.value(value: _urlImgBloc),
        BlocProvider.value(value: _customerCategoriesBloc),
      ],
      child: Scaffold(
        appBar: widget.isOrder
            ? CustomAppbar(
                title: Text(
                  'Đơn hàng mới',
                  style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                    color: Colors.black,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                visibleBottom: false,
              )
            : const AppbarAddNewCustomer(),
        body: BlocListener<CustomerBloc, CustomerState>(
          listener: _customerListener,
          child: SafeArea(
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
              child: Column(
                spacing: 20.h,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Visibility(
                    visible: widget.isOrder,
                    child: Row(
                      spacing: 20.w,
                      children: [
                        Expanded(
                          child: DecoratedBox(
                            decoration: BoxDecoration(
                              color: BackgroundColors.backgroundBrandPrimary,
                              borderRadius: BorderRadius.all(
                                Radius.circular(8.r),
                              ),
                            ),
                            child: SizedBox(height: 6.h),
                          ),
                        ),
                        Expanded(
                          child: DecoratedBox(
                            decoration: BoxDecoration(
                              color: BackgroundColors.backgroundBrandTertiary,
                              borderRadius: BorderRadius.all(
                                Radius.circular(8.r),
                              ),
                            ),
                            child: SizedBox(height: 6.h),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Visibility(
                    visible: widget.isOrder,
                    child: Text(
                      "Thông tin khách hàng",
                      style: Theme.of(context).textTheme.titleMedium!.copyWith(
                        fontSize: 15.sp,
                        color: TextColors.textDefaultPrimary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  BlocBuilder<SelectBloc<String?>, SelectState<String?>>(
                    bloc: _urlImgBloc,
                    builder: (context, state) {
                      return Center(
                        child: AvatarAddNewCustomer(
                          bloc: _avatarBloc,
                          urlImg: state.value,
                        ),
                      );
                    },
                  ),
                  BlocBuilder<CustomerBloc, CustomerState>(
                    bloc: _customerBloc,
                    builder: (context, state) {
                      return Form(
                        key: _formKey,
                        child: Column(
                          children: [
                            TitleAndContentCus(
                              title: 'Số điện thoại',
                              isRequired: true,
                              input: CustomInputField(
                                controller: _phoneCon,
                                hintStyle: hintTextStyle,
                                keyboardType: TextInputType.number,
                                inputFormatters: [
                                  FormatterService.phoneFormatter,
                                ],
                                hintText: 'Số điện thoại',
                                validator: (val) {
                                  if (val != null && val.length < 12) {
                                    return 'Số điện thoại phải có 10 số';
                                  }
                                  return null;
                                },
                                onChanged: (value) {
                                  final phone = value.trim().replaceAll(
                                    ' ',
                                    '',
                                  );

                                  _phoneDebounceTimer?.cancel();

                                  if (phone.length == 10 &&
                                      phone != _lastCheckedPhone) {
                                    _phoneDebounceTimer = Timer(
                                      const Duration(milliseconds: 500),
                                      () {
                                        _lastCheckedPhone = phone;
                                        _checkPhoneExists(phone);
                                      },
                                    );
                                  }

                                  // Reset form nếu user xóa số điện thoại
                                  if (phone.length < 10) {
                                    _resetFormFields();
                                  }
                                },
                                enabled: isEnabled,
                              ),
                            ),
                            _buildInputField(
                              'Họ và tên',
                              _nameCon,
                              hintTextStyle,
                              TextInputType.name,
                              isRequired: true,
                            ),
                            // _buildGenderDropdown(hintTextStyle),
                            // BirthdayField(
                            //   controller: _birthDayCon,
                            //   isEnabled: isEnabled,
                            // ),
                            _buildInputField(
                              'Email',
                              _emailCon,
                              hintTextStyle,
                              TextInputType.emailAddress,
                              validator: (v) {
                                final regex = RegExp(r'^[\w.+-]+@gmail\.com$');
                                return (v != null && regex.hasMatch(v))
                                    ? null
                                    : 'Email phải có định dạng hợp lệ';
                              },
                              isRequired: true,
                            ),
                            // SelectField<int?>(
                            //   title: 'Loại khách hàng',
                            //   items: {
                            //     for (final type in state.customerCategories)
                            //       type.id: type.name ?? '',
                            //   },
                            //   hint: 'Loại khách hàng',
                            //   bloc: _customerCateBloc,
                            //   onChanged: (_) {},
                            //   isRequired: true,
                            //   isEnabled: isEnabled,
                            // ),
                            MultiSelectField<int>(
                              title: 'Loại khách hàng',
                              bloc: _customerCategoriesBloc,
                              items: {
                                for (final type in state.customerCategories)
                                  type.id!: type.name ?? '',
                              },
                              hint: 'Chọn loại khách hàng',
                              onChanged: (selectedIds) {
                                // Xử lý khi thay đổi selection
                                print('Đã chọn: $selectedIds');
                              },
                              isRequired: true,
                              isEnabled: isEnabled,
                              showSelectedCount: true,
                            ),
                            Divider(
                              thickness: 0.5,
                              color: BorderColors.borderSeparatorNonOpaque,
                            ),
                            SizedBox(height: 16.h),
                            _buildProvinceDropdown(),
                            _buildWardDropdown(),
                            _buildAreaDropdown(),
                            _buildInputField(
                              'Mã đơn vị',
                              _unitCodeCon,
                              hintTextStyle,
                              TextInputType.text,
                              isRequired: true,
                            ),
                            _buildSchoolDropdown(),
                            _buildInputField(
                              'Chức vụ',
                              _positionCon,
                              hintTextStyle,
                              TextInputType.text,
                              isRequired: true,
                            ),
                            Divider(
                              thickness: 0.5,
                              color: BorderColors.borderSeparatorNonOpaque,
                            ),
                            SizedBox(height: 16.h),
                            _buildMultilineField(
                              'Yêu cầu khách hàng',
                              _cusRequestCon,
                              hintTextStyle,
                            ),
                            _buildMultilineField(
                              'Ghi chú khách hàng',
                              _noteCon,
                              hintTextStyle,
                            ),
                            BlocBuilder<CustomerBloc, CustomerState>(
                              builder: (context, state) {
                                if (state.detailCustomer != null) {
                                  if (widget.isOrder) {
                                    return CustomAdaptiveButton(
                                      text: 'Tiếp',
                                      textColor: TextColors.textButtonPrimary,
                                      width: 361.w,
                                      onPressed: () => context.push(
                                        "/order/new-order-step2",
                                        extra: {
                                          'idCustomer':
                                              state.detailCustomer!.id,
                                        },
                                      ),
                                    );
                                  } else {
                                    return CustomAdaptiveButton(
                                      text: 'Trở về',
                                      textColor: TextColors.textButtonPrimary,
                                      width: 361.w,
                                      onPressed: () => context.pop(),
                                    );
                                  }
                                }
                                return CustomAdaptiveButton(
                                  text: 'Lưu',
                                  textColor: TextColors.textButtonPrimary,
                                  width: 361.w,
                                  // height: 50.h,
                                  onPressed: _onSavePressed,
                                );
                              },
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  // ----- Build helper widgets -----
  Widget _buildInputField(
    String title,
    TextEditingController controller,
    TextStyle hintStyle,
    TextInputType keyboardType, {
    String? Function(String?)? validator,
    bool isRequired = false,
  }) {
    return TitleAndContentCus(
      title: title,
      input: CustomInputField(
        controller: controller,
        hintText: title,
        hintStyle: hintStyle,
        keyboardType: keyboardType,
        validator: validator,
        enabled: isEnabled,
      ),
      isRequired: isRequired,
    );
  }

  Widget _buildMultilineField(
    String title,
    TextEditingController controller,
    TextStyle hintStyle,
  ) {
    return TitleAndContentCus(
      title: title,
      input: CustomInputField(
        controller: controller,
        hintText: title,
        hintStyle: hintStyle,
        keyboardType: TextInputType.multiline,
        maxLines: null,
        isIgnoreValidate: true,
        enabled: isEnabled,
      ),
    );
  }

  // Widget _buildGenderDropdown(TextStyle hintStyle) {
  //   return BlocBuilder<SelectBloc<int>, SelectState<int>>(
  //     builder: (context, state) {
  //       return TitleAndContentCus(
  //         title: 'Giới tính',
  //         isRequired: true,
  //         input: CustomDropdown<int>(
  //           value: state.value,
  //           items: Gender.values.asMap().map(
  //             (index, gender) => MapEntry(index, gender.label),
  //           ),
  //           hintText: 'Giới tính',
  //           hintStyle: hintStyle,
  //           paddingButton: EdgeInsets.symmetric(
  //             vertical: 11.h,
  //             horizontal: 16.w,
  //           ),
  //           onChanged: (val) =>
  //               val != null ? _genderBloc.add(Select(value: val)) : null,
  //           isEnabled: isEnabled,
  //         ),
  //       );
  //     },
  //   );
  // }

  Widget _buildProvinceDropdown() {
    return BlocBuilder<CustomerBloc, CustomerState>(
      builder: (context, state) => SelectField<int?>(
        title: 'Thành phố',
        bloc: _cityBloc,
        items: {for (final p in state.provinces) p.id!: p.name!},
        hint: 'Thành phố',
        onChanged: (val) {
          if (val != null) {
            _cityBloc.add(Select(value: val));
            _customerBloc.add(FetchWards(provinceId: val));
          }
        },
        isRequired: true,
        isEnabled: isEnabled,
      ),
    );
  }

  Widget _buildWardDropdown() {
    return BlocBuilder<CustomerBloc, CustomerState>(
      builder: (context, state) {
        final items = state.wards.isNotEmpty
            ? {for (final w in state.wards) w.id!: w.name!}
            : {0: 'Vui lòng chọn thành phố'};
        return SelectField<int?>(
          title: 'Phường',
          bloc: _wardBloc,
          items: items,
          hint: 'Phường',
          onChanged: (val) =>
              val != null ? _wardBloc.add(Select(value: val)) : null,
          isRequired: true,
          isEnabled: isEnabled,
        );
      },
    );
  }

  Widget _buildAreaDropdown() {
    return BlocBuilder<
      PaginatorBloc<AreaEntity, NoParam>,
      PaginatorState<AreaEntity>
    >(
      bloc: _areaPaginatorBloc,
      builder: (context, state) {
        return TitleAndContentCus(
          title: 'Khu vực',
          input: ScrollDropdown<AreaEntity>(
            bloc: _areaBloc,
            paginatorBloc: _areaPaginatorBloc,
            loadMoreCallback: _loadMoreArea,
            idBuilder: (a) => a.id,
            labelBuilder: (a) => a.name ?? 'không có',
            hintText: 'Khu vực',
            isEnabled: isEnabled,
          ),
          isRequired: true,
        );
      },
    );
  }

  Widget _buildSchoolDropdown() {
    return BlocBuilder<
      PaginatorBloc<SchoolEntity, NoParam>,
      PaginatorState<SchoolEntity>
    >(
      bloc: _schoolPaginatorBloc,
      builder: (context, state) {
        return TitleAndContentCus(
          title: 'Trường học',
          input: ScrollDropdown<SchoolEntity>(
            bloc: _schoolBloc,
            paginatorBloc: _schoolPaginatorBloc,
            loadMoreCallback: _loadMoreSchool,
            idBuilder: (s) => s.id,
            labelBuilder: (s) => s.name ?? 'không có',
            hintText: 'Trường học',
            isEnabled: isEnabled,
          ),
          isRequired: true,
        );
      },
    );
  }

  // ----- Actions -----
  void _onSavePressed() {
    if (!_formKey.currentState!.validate()) return;
    if (!_validateRequiredFields(context)) return;

    final email = _emailCon.text.trim();
    final phone = _phoneCon.text.trim();

    _customerBloc.add(
      CustomerEvent.checkEmailPhone(
        email: email,
        phone: phone,
        type: 'customer',
      ),
    );
  }

  void _customerListener(BuildContext context, CustomerState state) {
    // 1️⃣ Loading
    if (state.isLoading) {
      if (!_isLoadingDialogShown) {
        _isLoadingDialogShown = true;
        showAppLoading(context);
      }
      return;
    }
    if (_isLoadingDialogShown) {
      _isLoadingDialogShown = false;
      if (context.mounted) context.pop();
    }

    // 2️⃣ Lỗi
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

    // 3️⃣ Xử lý khi tìm được customer theo phone (phải xử lý TRƯỚC emailPhoneStatus)
    if (state.detailCustomer != null && _phoneBeingChecked != null) {
      // Fill form với thông tin customer tìm được
      _fillFormWithExistingCustomer(state.detailCustomer!);

      // Hiện toast thông báo
      showAppToast(
        context,
        des: 'Đã tìm thấy khách hàng',
        type: ToastificationType.info,
      );

      _phoneBeingChecked = null;
      return;
    }

    // 4️⃣ Xử lý kết quả check email/phone
    final status = state.emailPhoneStatus;
    if (status != null) {
      // Trường hợp đang ở chế độ order và đang check phone từ onChanged
      if (_phoneBeingChecked != null) {
        if (status.phoneExists) {
          // Phone tồn tại -> search customer để lấy thông tin
          _customerBloc.add(SearchCustomerByPhone(phone: _phoneBeingChecked!));
          // Không reset _phoneBeingChecked ở đây, để phần 3️⃣ xử lý
        } else {
          // Phone chưa tồn tại -> reset và cho phép người dùng nhập tiếp
          _phoneBeingChecked = null;
        }
        _customerBloc.add(ResetEmailPhoneStatus());
        return;
      }

      // Trường hợp bấm nút "Lưu" (không có _phoneBeingChecked)
      if (status.emailExists) {
        showAppToast(
          context,
          des: 'Email đã tồn tại',
          type: ToastificationType.error,
        );
        _customerBloc.add(ResetEmailPhoneStatus());
        return;
      }

      if (status.phoneExists) {
        // Nếu không phải chế độ order thì báo lỗi
        if (!widget.isOrder) {
          showAppToast(
            context,
            des: 'Số điện thoại đã tồn tại',
            type: ToastificationType.error,
          );
        }
        _customerBloc.add(ResetEmailPhoneStatus());
        return;
      }

      // Email và phone đều không tồn tại -> tạo mới customer
      if (!status.emailExists && !status.phoneExists) {
        _createNewCustomer();
        _customerBloc.add(ResetEmailPhoneStatus());
      }

      return;
    }

    // 5️⃣ Tạo customer thành công
    if (state.addCustomerSuccess != null &&
        state.addCustomerSuccess! &&
        context.mounted) {
      showAppToast(
        context,
        des: 'Thêm khách hàng thành công',
        type: ToastificationType.success,
      );
      if (widget.isOrder) {
        context.push(
          "/order/new-order-step2",
          extra: {'idCustomer': state.idCustomer},
        );
      } else {
        context.pop(true);
      }
    }
  }

  void _createNewCustomer() {
    // String birthday = "";
    // if (_birthDayCon.text.trim().isNotEmpty) {
    //   birthday = DateFormat(
    //     'yyyy-MM-dd',
    //   ).format(DateFormat('dd/MM/yyyy').parse(_birthDayCon.text.trim()));
    // }

    // final genderValue = _genderBloc.state.value! + 1;
    final cleanedPhone = _phoneCon.text.replaceAll(RegExp(r'\D'), '');

    final selectedCategories = _customerCategoriesBloc.state.value ?? [];

    _customerBloc.add(
      AddNewCustomer(
        fullname: _nameCon.text.trim(),
        // birthday: birthday,
        // gender: genderValue,
        phone: cleanedPhone.trim(),
        email: _emailCon.text.trim(),
        position: _positionCon.text.trim(),
        notes: _noteCon.text.trim(),
        customerRequirements: _cusRequestCon.text.trim(),
        wardId: _wardBloc.state.value!,
        provinceId: _cityBloc.state.value!,
        areaId: _areaBloc.state.value!,
        schoolId: _schoolBloc.state.value!,
        avatar: _avatarBloc.state.value,
        customerCategories: selectedCategories,
        unitCode: _unitCodeCon.text.trim(),
      ),
    );
  }

  bool _validateRequiredFields(BuildContext context) {
    final requiredBlocs = {
      // 'giới tính': _genderBloc.state.value,
      'trường học': _schoolBloc.state.value,
      'khu vực': _areaBloc.state.value,
      'thành phố': _cityBloc.state.value,
      'phường/xã': _wardBloc.state.value,
      // 'ảnh đại diện': _avatarBloc.state.value,
      'loại khách hàng': _customerCategoriesBloc.state.value,
    };

    for (final entry in requiredBlocs.entries) {
      if (entry.value == null) {
        showAppToast(
          context,
          des: 'Vui lòng chọn ${entry.key}',
          type: ToastificationType.error,
        );
        return false;
      }
    }

    if (_customerCategoriesBloc.state.value == null ||
        _customerCategoriesBloc.state.value!.isEmpty) {
      showAppToast(
        context,
        des: 'Vui lòng chọn ít nhất một loại khách hàng',
        type: ToastificationType.error,
      );
      return false;
    }

    return true;
  }

  void _fillFormWithExistingCustomer(CustomerEntity customer) {
    isEnabled = false;
    _nameCon.text = customer.fullname ?? '';
    _emailCon.text = customer.email ?? '';
    _unitCodeCon.text = customer.unitCode ?? '';
    _positionCon.text = customer.position ?? '';
    _cusRequestCon.text = customer.customerRequirements ?? '';
    _noteCon.text = customer.notes ?? '';

    if (customer.phone != null && customer.phone!.isNotEmpty) {
      _phoneCon.text = _formatPhone(customer.phone!);
    }

    // if (customer.birthday != null && customer.birthday!.isNotEmpty) {
    //   _birthDayCon.text = customer.birthday!;
    // }

    // if (customer.gender != null) {
    //   _genderBloc.add(Select(value: customer.gender! - 1));
    // }

    if (customer.customerCategoryEntity != null) {
      _customerCategoriesBloc.add(
        Select(
          value: customer.customerCategoryEntity!
              .map((item) => item.id ?? 0)
              .toList(),
        ),
      );
    }

    if (customer.provinceId != null) {
      _cityBloc.add(Select(value: customer.provinceId!));
      _customerBloc.add(FetchWards(provinceId: customer.provinceId!));

      if (customer.wardId != null) {
        _wardBloc.add(Select(value: customer.wardId!));
      }
    }

    if (customer.areaId != null) {
      _areaBloc.add(Select(value: customer.areaId!));
    }

    if (customer.schoolId != null) {
      _schoolBloc.add(Select(value: customer.schoolId!));
    }

    if (customer.avatar != null && customer.avatar!.isNotEmpty) {
      _urlImgBloc.add(Select(value: customer.avatar!));
    }
  }

  String _formatPhone(String phone) {
    final cleanPhone = phone.replaceAll(RegExp(r'\D'), '');

    if (cleanPhone.length == 10) {
      return '${cleanPhone.substring(0, 4)} ${cleanPhone.substring(4, 7)} ${cleanPhone.substring(7)}';
    }
    return cleanPhone;
  }

  void _resetFormFields() {
    // Chỉ reset các trường không phải là phone
    _nameCon.clear();
    _emailCon.clear();
    _unitCodeCon.clear();
    // _birthDayCon.clear();
    _positionCon.clear();
    _cusRequestCon.clear();
    _noteCon.clear();

    // _genderBloc.add(const Select(value: null));
    // _customerCateBloc.add(const Select(value: null));
    _urlImgBloc.add(const Select(value: null));
    // _avatarBloc.add(const Select(value: null));

    // Reset customer detail trong bloc
    _customerBloc.add(const ResetCustomerDetail());
    _customerCategoriesBloc.add(const Select(value: []));
  }
}
