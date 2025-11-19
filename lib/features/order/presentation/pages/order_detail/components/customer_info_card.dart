import 'package:app_smartedu_3220/core/consts/app_colors.dart';
import 'package:app_smartedu_3220/features/order/presentation/bloc/order/order_bloc.dart';
import 'package:app_smartedu_3220/features/order/presentation/widgets/card_border.dart';
import 'package:app_smartedu_3220/features/order/presentation/widgets/icon_info_row.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CustomerInfoCard extends StatelessWidget {
  const CustomerInfoCard({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<OrderBloc, OrderState>(
      builder: (context, state) {
        return Visibility(
          visible:
              state.detailOrder != null && state.detailOrder!.customer != null,
          child: CardBorder(
            children: [
              IconInfoRow(
                icon: Icons.person,
                label: 'Khách hàng',
                value: state.detailOrder!.customer!.name ?? 'Chưa có',
                iconColor: IconColors.iconBrandPrimary,
              ),
              IconInfoRow(
                icon: Icons.phone,
                label: 'Số điện thoại',
                value: state.detailOrder!.customer!.phone ?? 'Chưa có',
                iconColor: IconColors.iconBrandPrimary,
              ),
              IconInfoRow(
                icon: Icons.place,
                label: 'Địa chỉ',
                value: state.detailOrder!.customer!.address ?? 'Chưa có',
                iconColor: IconColors.iconBrandPrimary,
              ),
              IconInfoRow(
                icon: Icons.business_rounded,
                label: 'Trường',
                value: state.detailOrder!.customer!.school != null
                    ? state.detailOrder!.customer!.school!.name ?? 'Chưa có'
                    : 'Chưa có',
                iconColor: IconColors.iconBrandPrimary,
              ),
            ],
          ),
        );
      },
    );
  }
}
