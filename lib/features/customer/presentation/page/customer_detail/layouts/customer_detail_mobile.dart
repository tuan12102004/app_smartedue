import 'package:app_smartedu_3220/common/extensions/cus_gender_extention.dart';
import 'package:app_smartedu_3220/core/consts/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../../../common/extensions/cus_type_extension.dart';
import '../../../../../../common/widgets/custom_adaptive_tap_effect.dart';
import '../../../../../../common/widgets/custom_appbar.dart';
import '../../../../../../core/di/service_locator.dart';
import '../../../bloc/customer_bloc.dart';
import '../components/customer_avatar_detail.dart';
import '../components/customer_detail_shimmer.dart';
import '../widget/user_info_field.dart';

class CustomerDetailMobile extends StatefulWidget {
  final int customerId;

  const CustomerDetailMobile({super.key, required this.customerId});

  @override
  State<CustomerDetailMobile> createState() => _CustomerDetailMobileState();
}

class _CustomerDetailMobileState extends State<CustomerDetailMobile> {
  late final CustomerBloc _customerBloc;

  @override
  void initState() {
    super.initState();
    _customerBloc = sl<CustomerBloc>();
    _customerBloc.add(GetDetailCustomer(id: widget.customerId));
  }

  Future<void> _onRefresh() async {
    _customerBloc.add(CustomerEvent.getDetailCustomer(id: widget.customerId));
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => _customerBloc,
      child: Scaffold(
        appBar: CustomAppbar(
          leading: IconButton(
            onPressed: () => context.pop(true),
            icon: Icon(
              Icons.arrow_back_ios_new,
              size: 22.w,
              color: IconColors.iconNavigationBarEnabled,
            ),
          ),
          actions: [
            BlocBuilder<CustomerBloc, CustomerState>(
              bloc: _customerBloc,
              builder: (context, state) {
                final detail = state.detailCustomer;
                return Padding(
                  padding: EdgeInsets.only(right: 16.w),
                  child: CustomAdaptiveTapEffect(
                    onPressed: () async {
                      final result = await context.push<String>(
                        '/customer/customer-edit',
                        extra: detail,
                      );
                      if (result == 'update-success') {
                        _customerBloc.add(
                          GetDetailCustomer(id: widget.customerId),
                        );
                      }
                    },
                    child: Icon(
                      Icons.edit,
                      color: IconColors.iconNavigationBarEnabled,
                      size: 22.w,
                    ),
                  ),
                );
              },
            ),
          ],

          visibleBottom: false,
          title: Text(
            'Khách hàng',
            style: Theme.of(context).textTheme.labelMedium!.copyWith(
              color: TextColors.textNavigationBarDefault,
              fontSize: 17.sp,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        body: SafeArea(
          child: BlocBuilder<CustomerBloc, CustomerState>(
            bloc: _customerBloc, // Sử dụng bloc từ sl<>
            builder: (context, state) {
              if (state.isLoading) {
                return CustomerDetailShimmer();
              }
              final detail = state.detailCustomer;
              if (detail == null) {
                return const Center(
                  child: Text('Không tìm thấy thông tin khách hàng'),
                );
              }
              final customerTypeEnum = CustomerTypeX.fromValue(
                detail.customerType,
              );
              final genderEnum = GenderX.fromValue(detail.gender);
              // final customerTypeChangeEnum = detail.customerTypeChange != null
              //     ? CustomerTypeX.fromValue(detail.customerTypeChange!)
              //     : null;
              return Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: RefreshIndicator(
                  onRefresh: _onRefresh,
                  child: ListView(
                    children: [
                      CustomerAvatarDetail(
                        image:
                            detail.avatar ?? 'https://via.placeholder.com/150',
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          UserInfoField(
                            label: 'Họ và tên',
                            value: detail.fullname ?? 'Chưa có tên',
                          ),
                          UserInfoField(
                            label: 'Giới tính',
                            value: genderEnum?.label ?? 'Không xác định',
                            isTwoColumn: true,
                            secondLabel: 'Ngày sinh',
                            secondValue: detail.birthday ?? 'Không rõ',
                          ),
                          UserInfoField(
                            label: 'Email',
                            value: detail.email ?? 'Không có',
                          ),
                          UserInfoField(
                            label: 'Số điện thoại',
                            value: detail.phone ?? 'Không có',
                          ),
                          UserInfoField(
                            label: 'Loại khách hàng',
                            value: detail.customerCategoryEntity != null
                                ? detail.customerCategoryEntity!
                                      .map((item) => item.name ?? '')
                                      .join(", ")
                                : 'Không có',
                          ),
                          Divider(
                            thickness: 0.5,
                            color: BorderColors.borderSeparatorNonOpaque,
                            height: 0.5.h,
                          ),
                          SizedBox(height: 16.h),
                          UserInfoField(
                            label: 'Thành phố',
                            value: detail.province ?? 'Không có',
                          ),
                          UserInfoField(
                            label: 'Phường',
                            value: detail.ward ?? 'Không có',
                            isTwoColumn: true,
                            secondLabel: 'Khu vực',
                            secondValue: detail.area ?? 'Không có',
                          ),
                          UserInfoField(
                            label: 'Mã đơn vị',
                            value: detail.unitCode ?? 'Không có',
                          ),
                          UserInfoField(
                            label: 'Tên trường',
                            value: detail.school ?? 'Không có',
                          ),
                          Divider(
                            thickness: 0.5,
                            color: BorderColors.borderSeparatorNonOpaque,
                            height: 0.5.h,
                          ),
                          SizedBox(height: 16.h),
                          UserInfoField(
                            label: 'Yêu cầu khách hàng',
                            value: detail.customerRequirements ?? 'Không có',
                          ),
                          UserInfoField(
                            label: 'Ghi chú khách hàng',
                            value: detail.notes ?? 'Không có',
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
