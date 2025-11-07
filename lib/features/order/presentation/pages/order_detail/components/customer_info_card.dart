import 'package:app_smartedu_3220/core/consts/app_colors.dart';
import 'package:app_smartedu_3220/features/order/presentation/widgets/card_border.dart';
import 'package:app_smartedu_3220/features/order/presentation/widgets/icon_info_row.dart';
import 'package:flutter/material.dart';

class CustomerInfoCard extends StatelessWidget {
  const CustomerInfoCard({super.key});

  @override
  Widget build(BuildContext context) {
    return CardBorder(
      children: [
        IconInfoRow(
          icon: Icons.person,
          label: 'Khách hàng',
          value: 'Trần Quốc Khánh',
          iconColor: IconColors.iconBrandPrimary,
        ),
        IconInfoRow(
          icon: Icons.phone,
          label: 'Số điện thoại',
          value: '0987878768',
          iconColor: IconColors.iconBrandPrimary,
        ),
        IconInfoRow(
          icon: Icons.place,
          label: 'Địa chỉ',
          value: 'Khu vực Tân Định, phường 8, quận 1',
          iconColor: IconColors.iconBrandPrimary,
        ),
        IconInfoRow(
          icon: Icons.business_rounded,
          label: 'Trường',
          value: 'THCS Kim Đồng',
          iconColor: IconColors.iconBrandPrimary,
        ),
      ],
    );
  }
}
