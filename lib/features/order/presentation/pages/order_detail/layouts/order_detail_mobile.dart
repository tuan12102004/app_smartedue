import 'package:app_smartedu_3220/common/blocs/dialog_observer/dialog_observer_bloc.dart';
import 'package:app_smartedu_3220/common/widgets/custom_appbar.dart';
import 'package:app_smartedu_3220/core/di/service_locator.dart';
import 'package:app_smartedu_3220/core/utils/util_methods.dart';
import 'package:app_smartedu_3220/features/order/presentation/bloc/order/order_bloc.dart';
import 'package:app_smartedu_3220/features/order/presentation/pages/order_detail/components/customer_info_card.dart';
import 'package:app_smartedu_3220/features/order/presentation/pages/order_detail/components/order_info_card.dart';
import 'package:app_smartedu_3220/features/order/presentation/pages/order_detail/components/product_list_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:toastification/toastification.dart';

class OrderDetailMobile extends StatelessWidget {
  const OrderDetailMobile({super.key, required this.id});
  final int id;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<OrderBloc>()..add(GetOrderDetail(id: id)),
      child: BlocListener<OrderBloc, OrderState>(
        listener: (context, state) {
          if (state.isLoading) {
            showAppLoading(context);
          } else if (state.failure != null) {
            if (context.mounted) {
              if (sl<DialogObserverBloc>().state.dialogQuantity > 0) {
                context.pop();
              }
              showAppToast(
                context,
                des: state.failure!.err,
                type: ToastificationType.error,
              );
            }
          } else if (state.detailOrder != null) {
            if (context.mounted) {
              if (sl<DialogObserverBloc>().state.dialogQuantity > 0) {
                context.pop();
              }
            }
          }
        },
        child: Scaffold(
          appBar: CustomAppbar(
            title: Text(
              'Chi tiết đơn hàng',
              style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                color: Colors.black,
                fontWeight: FontWeight.w600,
              ),
            ),
            visibleBottom: false,
          ),
          body: SafeArea(
            child: SingleChildScrollView(
              padding: EdgeInsets.all(16.w),
              child: BlocBuilder<OrderBloc, OrderState>(
                builder: (context, state) {
                  if (state.detailOrder != null) {
                    return Column(
                      spacing: 16.h,
                      children: [
                        OrderInfoCard(),
                        CustomerInfoCard(),
                        ProductListCard(),
                      ],
                    );
                  }
                  return SizedBox();
                },
              ),
            ),
          ),
        ),
      ),
    );
  }
}
