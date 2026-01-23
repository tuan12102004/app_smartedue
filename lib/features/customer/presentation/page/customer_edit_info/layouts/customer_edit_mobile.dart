import 'dart:io';
import 'package:app_smartedu_3220/common/extensions/cus_gender_extention.dart';
import 'package:app_smartedu_3220/features/customer/domain/entites/customer_entity.dart';
import 'package:app_smartedu_3220/features/customer/presentation/widget/multi_select_field.dart';
import 'package:app_smartedu_3220/features/school/domain/entities/school_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:toastification/toastification.dart';
import '../../../../../../common/blocs/dialog_observer/dialog_observer_bloc.dart';
import '../../../../../../common/blocs/paginator/paginator_bloc.dart';
import '../../../../../../common/blocs/select/select_bloc.dart';
import '../../../../../../common/enums/gender.dart';
import '../../../../../../common/extensions/cus_type_extension.dart';
import '../../../../../../common/widgets/custom_adaptive_button.dart';
import '../../../../../../common/widgets/custom_input_field.dart';
import '../../../../../../common/widgets/custom_dropdown.dart';
import '../../../../../../core/consts/app_colors.dart';
import '../../../../../../core/di/service_locator.dart';
import '../../../../../../core/services/formatter_service.dart';
import '../../../../../../core/usecase/usecase.dart';
import '../../../../../../core/utils/util_methods.dart';
import '../../../../../area/domain/etities/area_entity.dart';
import '../../../../../area/domain/usecase/get_all_area_usecase.dart';
import '../../../../../school/domain/usecase/get_all_school_usecase.dart';
import '../../../bloc/customer_bloc.dart';
import '../../../widget/scroll_dropdown.dart';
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
  late final SelectBloc<int?> _wardBloc = SelectBloc<int?>();
  late final SelectBloc<int?> _areaBloc = SelectBloc<int?>();
  late final SelectBloc<int?> _schoolBloc = SelectBloc<int?>();
  late final PaginatorBloc<AreaEntity, NoParam> _areaPaginatorBloc =
      PaginatorBloc<AreaEntity, NoParam>();
  late final PaginatorBloc<SchoolEntity, NoParam> _schoolPaginatorBloc =
      PaginatorBloc<SchoolEntity, NoParam>();
  // late final SelectBloc<int?> _customerTypeBloc = SelectBloc<int?>();
  final SelectBloc<List<int>> _customerCategoriesBloc = SelectBloc<List<int>>();
  late final SelectBloc<File?> _avatarBloc = SelectBloc<File?>();
  String? _oldAvatarUrl;
  bool _isLoadingDialogShown = false;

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
  final _limit = 10;

  @override
  void initState() {
    super.initState();

    final customer = widget.customer;

    _customerBloc = sl<CustomerBloc>();
    _oldAvatarUrl = customer.avatar;
    if (_oldAvatarUrl == null || _oldAvatarUrl!.isEmpty) {
      _avatarBloc.add(Select(value: null));
    }

    // Khởi tạo các TextEditingController
    _nameCon.text = customer.fullname ?? '';
    _emailCon.text = customer.email ?? '';
    final rawPhone = customer.phone ?? '';
    String formattedPhone = '';
    for (int i = 0; i < rawPhone.length && i < 10; i++) {
      formattedPhone += rawPhone[i];
      if (i == 3 || i == 6) formattedPhone += ' ';
    }
    _phoneCon.text = formattedPhone;
    _birthDayCon.text = customer.birthday ?? '';
    _unitCodeCon.text = customer.unitCode ?? '';
    _positionCon.text = customer.position ?? '';
    _cusRequestCon.text = customer.customerRequirements ?? '';
    _noteCon.text = customer.notes ?? '';
    _loadInitialData();
    _customerBloc.add(FetchWards(provinceId: customer.provinceId ?? 0));

    // Set giá trị gender
    final selectedGender = GenderX.fromValue(customer.gender) ?? Gender.other;
    _genderBloc.add(Select(value: selectedGender.value));

    // Set các SelectBloc khác
    _cityBloc.add(Select(value: customer.provinceId));
    _wardBloc.add(Select(value: customer.wardId));
    final areaId = widget.customer.areaId;
    if (areaId != null) {
      _ensureAreaLoaded(areaId);
    }
    _areaBloc.add(Select(value: areaId));

    final schoolId = widget.customer.schoolId;
    if (schoolId != null) {
      _ensureSchoolLoaded(schoolId);
    }
    _schoolBloc.add(Select(value: schoolId));

    // Lấy customerType hợp lệ hoặc fallback sang customerTypeChange
    // final customerTypeValue =
    //     CustomerTypeX.fromValue(widget.customer.customerType)?.value ??
    //     widget.customer.customerTypeChange;
    // // Gửi giá trị vào bloc
    // _customerTypeBloc.add(
    //   Select<int?>(
    //     value: customer.customerCategoryEntity != null
    //         ? customer.customerCategoryEntity!.id
    //         : 0,
    //   ),
    // );
    _initializeCustomerCategories();
    _customerBloc.add(FetchCustomerCategories());
  }

  void _initializeCustomerCategories() {
    final customer = widget.customer;
    List<int> categoryIds = [];

    // Nếu có nhiều categories (từ API trả về list)
    if (customer.customerCategoryEntity != null &&
        customer.customerCategoryEntity!.isNotEmpty) {
      categoryIds = customer.customerCategoryEntity!
          .map((item) => item.id ?? 0)
          .toList();
    }
    // Fallback: nếu chỉ có 1 category
    else if (customer.customerCategoryEntity != null) {
      final id = customer.customerCategoryEntity!.first.id;
      if (id != null) {
        categoryIds = [id];
      }
    }
    // Fallback: từ customerTypeChange
    else if (customer.customerTypeChange != null) {
      categoryIds = [customer.customerTypeChange!];
    }

    _customerCategoriesBloc.add(Select(value: categoryIds));
  }

  void _loadInitialData() {
    _customerBloc.add(FetchProvinces());
    _customerBloc.add(FetchSchools(limit: _limit, page: 1));
    // Area: load trang đầu
    _areaPaginatorBloc.add(
      LoadInitial(
        usecase: sl<GetAllAreaUsecase>(),
        limit: _limit,
        param: NoParam(),
      ),
    );
    _schoolPaginatorBloc.add(
      LoadInitial(
        usecase: sl<GetAllSchoolUsecase>(),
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

  Future<void> _ensureAreaLoaded(int areaId) async {
    while (!_areaPaginatorBloc.state.items.any((e) => e.id == areaId)) {
      if (_areaPaginatorBloc.state.isLastPage) break;
      _areaPaginatorBloc.add(
        LoadMore(
          usecase: sl<GetAllAreaUsecase>(),
          limit: _limit,
          param: NoParam(),
        ),
      );

      await _areaPaginatorBloc.stream.firstWhere((s) => !s.isLoadMore);
    }
    // Set giá trị
    if (_areaPaginatorBloc.state.items.any((e) => e.id == areaId)) {
      _areaBloc.add(Select(value: areaId));
    }
  }

  Future<void> _ensureSchoolLoaded(int schoolId) async {
    while (!_schoolPaginatorBloc.state.items.any((e) => e.id == schoolId)) {
      if (_schoolPaginatorBloc.state.isLastPage) break;

      _schoolPaginatorBloc.add(
        LoadMore(
          usecase: sl<GetAllSchoolUsecase>(),
          limit: _limit,
          param: NoParam(),
        ),
      );

      await _schoolPaginatorBloc.stream.firstWhere((s) => !s.isLoadMore);
    }

    // Nếu đã load ra trường cần
    if (_schoolPaginatorBloc.state.items.any((e) => e.id == schoolId)) {
      _schoolBloc.add(Select(value: schoolId));
    }
  }

  @override
  void dispose() {
    _genderBloc.close();
    _cityBloc.close();
    _schoolBloc.close();
    _wardBloc.close();
    _areaBloc.close();
    _avatarBloc.close();
    _customerCategoriesBloc.close();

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
        BlocProvider.value(value: _customerCategoriesBloc),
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
                          keyboardType: TextInputType.phone,
                          inputFormatters: [FormatterService.phoneFormatter],
                          hintText: 'Số điện thoại',
                          validator: (val) {
                            if (val != null && val.length < 12) {
                              return 'Số điện thoại phải có 10 số';
                            }
                            return null;
                          },
                        ),
                      ),
                      BlocBuilder<CustomerBloc, CustomerState>(
                        builder: (context, state) {
                          return MultiSelectField<int>(
                            title: 'Loại khách hàng',
                            bloc: _customerCategoriesBloc,
                            items: {
                              for (final type in state.customerCategories)
                                if (type.id != null) type.id!: type.name ?? '',
                            },
                            hint: 'Chọn loại khách hàng',
                            isRequired: true,
                            showSelectedCount: true,
                            maxSelection: 5, // Giới hạn tối đa 5 loại
                            onChanged: (selectedIds) {
                              // Optional: Handle change
                              print('Đã chọn categories: $selectedIds');
                            },
                          );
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
                                setState(() {
                                  _wardBloc.add(Select(value: val));
                                });
                              }
                            },
                          );
                        },
                      ),

                      // Dropdown Khu vực
                      BlocBuilder<
                        PaginatorBloc<AreaEntity, NoParam>,
                        PaginatorState<AreaEntity>
                      >(
                        bloc: _areaPaginatorBloc,
                        builder: (context, state) {
                          return TitleAndContentCus(
                            title: 'Khu Vực',
                            input: ScrollDropdown<AreaEntity>(
                              bloc: _areaBloc,
                              paginatorBloc: _areaPaginatorBloc,
                              loadMoreCallback: _loadMoreArea,
                              idBuilder: (a) => a.id,
                              labelBuilder: (a) => a.name ?? '',
                              hintText: 'Khu vực',
                            ),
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
                      BlocBuilder<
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
                            ),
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
                        width: 361.w,
                        text: 'Cập nhật',
                        textColor: TextColors.textButtonPrimary,
                        onPressed: () {
                          // Validate form
                          if (!_formKey.currentState!.validate()) return;
                          if (!_validateRequiredFields(context)) return;

                          final email = _emailCon.text.trim();
                          final cleanedPhone = _phoneCon.text.replaceAll(
                            RegExp(r'\D'),
                            '',
                          );
                          final oldPhone = widget.customer.phone?.replaceAll(
                            RegExp(r'\D'),
                            '',
                          );

                          // So sánh email & phone có thay đổi không
                          final isEmailChanged = email != widget.customer.email;
                          final isPhoneChanged = cleanedPhone != oldPhone;

                          // Nếu có thay đổi email hoặc phone → check trùng
                          if (isEmailChanged || isPhoneChanged) {
                            _customerBloc.add(
                              CustomerEvent.checkEmailPhone(
                                email: isEmailChanged ? email : null,
                                phone: isPhoneChanged ? cleanedPhone : null,
                                type: 'customer',
                              ),
                            );
                          } else {
                            // Nếu không thay đổi → dispatch update trực tiếp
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
    if (state.isLoading && !_isLoadingDialogShown) {
      _isLoadingDialogShown = true;
      showAppLoading(context);
      return;
    }
    if (!state.isLoading && _isLoadingDialogShown) {
      _isLoadingDialogShown = false;
      if (context.mounted) context.pop(); // pop loading dialog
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
      if (status.emailExists &&
          isEmailChanged &&
          email != widget.customer.email) {
        showAppToast(
          context,
          des: 'Email đã tồn tại',
          type: ToastificationType.error,
        );
        _customerBloc.add(CustomerEvent.resetEmailPhoneStatus());
        return;
      }
      if (status.phoneExists && isPhoneChanged) {
        showAppToast(
          context,
          des: 'Số điện thoại đã tồn tại',
          type: ToastificationType.error,
        );
        _customerBloc.add(CustomerEvent.resetEmailPhoneStatus());
        return;
      }
      // Nếu email & phone ok → dispatch update profile
      if (!status.emailExists &&
          !status.phoneExists &&
          !state.updateCustomerSuccess &&
          !state.isLoading) {
        _dispatchUpdateCustomer(context);
        _customerBloc.add(CustomerEvent.resetEmailPhoneStatus());
        return;
      }
    }
    if (state.updateCustomerSuccess && context.mounted) {
      showAppToast(
        context,
        des: 'Sửa thành công',
        type: ToastificationType.success,
      );

      Future.delayed(const Duration(milliseconds: 2100), () {
        if (context.mounted) {
          context.pop('update-success');
        }
      });
    }
  }

  void _dispatchUpdateCustomer(BuildContext context) {
    final birthday = DateFormat(
      'yyyy-MM-dd',
    ).format(DateFormat('dd/MM/yyyy').parse(_birthDayCon.text.trim()));
    final selectedGender =
        GenderX.fromValue(_genderBloc.state.value) ?? Gender.other;
    final genderValue = selectedGender.value;
    final cleanedPhone = _phoneCon.text.replaceAll(RegExp(r'\D'), '');

    final selectedCategories = _customerCategoriesBloc.state.value ?? [];

    _customerBloc.add(
      CustomerEvent.updateProfileCustomer(
        id: widget.customer.id ?? 0,
        fullname: _nameCon.text.trim(),
        birthday: birthday,
        gender: genderValue,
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
        oldAvatar: _oldAvatarUrl,
        customerCategories: selectedCategories,
        unitCode: _unitCodeCon.text.trim(),
        customerTypeChange: '',
      ),
    );
  }

  bool _validateRequiredFields(BuildContext context) {
    final gender = _genderBloc.state.value;
    final school = _schoolBloc.state.value;
    final area = _areaBloc.state.value;
    final city = _cityBloc.state.value;
    final ward = _wardBloc.state.value;
    final categories = _customerCategoriesBloc.state.value;
    final birthday = _birthDayCon.text.trim();

    if (school == null) {
      showAppToast(
        context,
        des: 'Vui lòng chọn trường học',
        type: ToastificationType.error,
      );
      return false;
    }
    if (area == null) {
      showAppToast(
        context,
        des: 'Vui lòng chọn khu vực',
        type: ToastificationType.error,
      );
      return false;
    }
    if (city == null) {
      showAppToast(
        context,
        des: 'Vui lòng chọn thành phố',
        type: ToastificationType.error,
      );
      return false;
    }
    if (ward == null) {
      showAppToast(
        context,
        des: 'Vui lòng chọn phường/xã',
        type: ToastificationType.error,
      );
      return false;
    }
    if (gender == null) {
      showAppToast(
        context,
        des: 'Vui lòng chọn giới tính',
        type: ToastificationType.error,
      );
      return false;
    }
    if (categories == null || categories.isEmpty) {
      showAppToast(context, des: 'Vui lòng chọn ít nhất một loại khách hàng');
      return false;
    }
    if (birthday.isEmpty || birthday == 'N/A') {
      showAppToast(
        context,
        des: 'Vui lòng chọn ngày sinh',
        type: ToastificationType.error,
      );
      return false;
    }

    return true;
  }
}
