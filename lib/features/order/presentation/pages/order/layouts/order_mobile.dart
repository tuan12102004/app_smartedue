import 'package:app_smartedu_3220/common/blocs/select/select_bloc.dart';
import 'package:app_smartedu_3220/common/widgets/custom_adaptive_button.dart';
import 'package:app_smartedu_3220/common/widgets/custom_adaptive_checkbox.dart';
import 'package:app_smartedu_3220/common/widgets/custom_adaptive_tap_effect.dart';
import 'package:app_smartedu_3220/common/widgets/custom_appbar.dart';
import 'package:app_smartedu_3220/common/widgets/custom_input_field.dart';
import 'package:app_smartedu_3220/core/consts/app_colors.dart';
import 'package:app_smartedu_3220/core/di/service_locator.dart';
import 'package:app_smartedu_3220/features/order/presentation/pages/order/components/list_order.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class OrderMobile extends StatefulWidget {
  const OrderMobile({super.key});

  @override
  State<OrderMobile> createState() => _OrderMobileState();
}

class _OrderMobileState extends State<OrderMobile> {
  final listStatus = {
    1: 'Khách có nhu cầu',
    2: 'Sale liên hệ',
    3: 'Khách đặt hàng',
    4: 'Đã nộp hợp đồng',
    5: 'Đã thanh toán',
    6: 'Đã hủy',
  };
  late final SelectBloc<Set<int>> _selectBloc;

  @override
  void initState() {
    _selectBloc = sl<SelectBloc<Set<int>>>();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [BlocProvider.value(value: _selectBloc)],
      child: Scaffold(
        appBar: CustomAppbar(
          leading: SizedBox(),
          actions: [
            Padding(
              padding: EdgeInsets.only(right: 16.w),
              child: CustomAdaptiveTapEffect(
                onPressed: () {
                  showModalBottomSheet<void>(
                    context: context,
                    showDragHandle: true,
                    builder: (BuildContext context) {
                      return _buildBottomSheet();
                    },
                  );
                },
                child: Icon(
                  Icons.filter_list_rounded,
                  color: IconColors.iconNavigationBarEnabled,
                  size: 22.w,
                ),
              ),
            ),
          ],
          title: Text(
            'Đơn hàng',
            style: Theme.of(context).textTheme.bodyLarge!.copyWith(
              color: Colors.black,
              fontWeight: FontWeight.w600,
            ),
          ),
          visibleBottom: false,
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            context.push('/order/new-order-step1');
          },
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(100.r)),
          ),
          child: Icon(Icons.add),
        ),
        body: SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.all(16.w),
            child: Column(
              spacing: 30.h,
              children: [
                CustomInputField(
                  hintText: 'Tìm kiếm',
                  prefixIcon: Icon(
                    Icons.search_rounded,
                    color: IconColors.iconDefaultSecondary,
                  ),
                  fillColor: ElementColors.elementDefaultQuaternary,
                  onChanged: (value) {},
                ),
                ListOrder(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBottomSheet() {
    return BlocBuilder<SelectBloc<Set<int>>, SelectState<Set<int>>>(
      bloc: _selectBloc,
      builder: (context, state) {
        final selected = state.value ?? <int>{};

        return Container(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          width: double.infinity,
          decoration: BoxDecoration(
            color: BackgroundColors.backgroundBottomSheetDefault,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(12.r),
              topRight: Radius.circular(12.r),
            ),
          ),
          child: SingleChildScrollView(
            child: Column(
              spacing: 24.h,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Bộ lọc nâng cao",
                      style: Theme.of(context).textTheme.titleLarge!.copyWith(
                        fontWeight: FontWeight.w700,
                        color: TextColors.textDefaultPrimary,
                      ),
                    ),
                    CustomAdaptiveTapEffect(
                      onPressed: () {
                        context.pop();
                        _selectBloc.add(Select(value: <int>{}));
                      },
                      child: CircleAvatar(
                        backgroundColor: ElementColors.elementDefaultTertiary,
                        child: Icon(
                          Icons.close_rounded,
                          color: IconColors.iconDefaultSecondary,
                        ),
                      ),
                    ),
                  ],
                ),
                Column(
                  spacing: 20.h,
                  children: [
                    for (var el in listStatus.entries) ...[
                      Row(
                        spacing: 2.w,
                        children: [
                          CustomAdaptiveCheckbox(
                            value: selected.contains(el.key),
                            onChanged: (checked) {
                              final newSelected = Set<int>.from(selected);
                              if (checked == true) {
                                newSelected.add(el.key);
                              } else {
                                newSelected.remove(el.key);
                              }
                              _selectBloc.add(Select(value: newSelected));
                            },
                          ),
                          Text(
                            el.value,
                            style: Theme.of(context).textTheme.titleMedium!
                                .copyWith(
                                  fontSize: 17.sp,
                                  color: TextColors.textDefaultPrimary,
                                ),
                          ),
                        ],
                      ),
                    ],

                    CustomAdaptiveButton(
                      onPressed: () {
                        context.pop();
                      },
                      text: 'Áp dụng',
                      width: double.infinity,
                      textColor: TextColors.textButtonPrimary,
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
