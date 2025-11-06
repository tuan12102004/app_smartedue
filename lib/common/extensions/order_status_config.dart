import 'package:app_smartedu_3220/common/enums/order_status.dart';
import 'package:app_smartedu_3220/core/consts/app_colors.dart';
import 'package:flutter/material.dart';

extension OrderStatusConfig on OrderStatus {
  Color get backgroundColor {
    switch (this) {
      case OrderStatus.ordered:
        return ColorRamp.purple100;
      case OrderStatus.interested:
        return BackgroundColors.backgroundDefaultTertiary;
      case OrderStatus.paid:
        return BackgroundColors.backgroundSuccessTertiary;
      case OrderStatus.contacted:
        return BackgroundColors.backgroundWarningTertiary;
      case OrderStatus.submitted:
        return BackgroundColors.backgroundInfoPrimary;
      case OrderStatus.cancelled:
        return BackgroundColors.backgroundErrorTertiary;
    }
  }

  Color get iconColor {
    switch (this) {
      case OrderStatus.ordered:
        return ColorRamp.purple500;
      case OrderStatus.interested:
        return IconColors.iconDefaultSecondary;
      case OrderStatus.paid:
        return IconColors.iconSuccessPrimary;
      case OrderStatus.contacted:
        return BackgroundColors.backgroundWarningPrimary;
      case OrderStatus.submitted:
        return BackgroundColors.backgroundDefaultPrimary;
      case OrderStatus.cancelled:
        return IconColors.iconErrorPrimary;
    }
  }

  Color get textColor {
    switch (this) {
      case OrderStatus.ordered:
        return ColorRamp.purple500;
      case OrderStatus.interested:
        return TextColors.textDefaultSecondary;
      case OrderStatus.paid:
        return TextColors.textSuccessPrimary;
      case OrderStatus.contacted:
        return TextColors.textWarningPrimary;
      case OrderStatus.submitted:
        return TextColors.textBrandOnbrand;
      case OrderStatus.cancelled:
        return TextColors.textErrorPrimary;
    }
  }

  IconData get icon {
    switch (this) {
      case OrderStatus.ordered:
        return Icons.error;
      case OrderStatus.interested:
        return Icons.add_circle;
      case OrderStatus.paid:
        return Icons.check_circle;
      case OrderStatus.contacted:
        return Icons.watch_later;
      case OrderStatus.submitted:
        return Icons.check_circle;
      case OrderStatus.cancelled:
        return Icons.cancel;
    }
  }

  String get label {
    switch (this) {
      case OrderStatus.ordered:
        return 'Khách đặt hàng';
      case OrderStatus.interested:
        return 'Khách có nhu cầu';
      case OrderStatus.paid:
        return 'Đã thanh toán';
      case OrderStatus.contacted:
        return 'Sale liên hệ';
      case OrderStatus.submitted:
        return 'Đã nộp hợp đồng';
      case OrderStatus.cancelled:
        return 'Đã hủy';
    }
  }
}
