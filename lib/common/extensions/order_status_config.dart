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
      case OrderStatus.contractCompleted:
        return BackgroundColors.backgroundBrandPrimary;
      case OrderStatus.deploying:
        return BackgroundColors.backgroundButtonPrimary;
      case OrderStatus.deploymentCompleted:
        return BackgroundColors.backgroundInfoSecondary;
      case OrderStatus.invoiceIssued:
        return BackgroundColors.backgroundWarningSecondary;
      case OrderStatus.waitingForPayment:
        return BackgroundColors.backgroundSubmitPrimary;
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
      case OrderStatus.contractCompleted:
        return IconColors.iconButtonPrimary;
      case OrderStatus.deploying:
        return IconColors.iconButtonPrimary;
      case OrderStatus.deploymentCompleted:
        return IconColors.iconButtonPrimary;
      case OrderStatus.invoiceIssued:
        return IconColors.iconDefaultSecondary;
      case OrderStatus.waitingForPayment:
        return IconColors.iconButtonPrimary;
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
      case OrderStatus.contractCompleted:
        return IconColors.iconButtonPrimary;
      case OrderStatus.deploying:
        return IconColors.iconBrandOnbrand;
      case OrderStatus.deploymentCompleted:
        return IconColors.iconBrandOnbrand;
      case OrderStatus.invoiceIssued:
        return IconColors.iconDefaultSecondary;
      case OrderStatus.waitingForPayment:
        return IconColors.iconBrandOnbrand;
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
      case OrderStatus.contractCompleted:
        return Icons.assignment_turned_in_rounded;
      case OrderStatus.deploying:
        return Icons.list_rounded;
      case OrderStatus.deploymentCompleted:
        return Icons.playlist_add_check_rounded;
      case OrderStatus.invoiceIssued:
        return Icons.receipt_rounded;
      case OrderStatus.waitingForPayment:
        return Icons.paid;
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
      case OrderStatus.contractCompleted:
        return 'Hoàn thiện hợp đồng';
      case OrderStatus.deploying:
        return 'Đang triển khai';
      case OrderStatus.deploymentCompleted:
        return 'Hoàn thành triển khai';
      case OrderStatus.invoiceIssued:
        return 'Xuất hóa đơn';
      case OrderStatus.waitingForPayment:
        return 'Chờ thanh toán';
    }
  }
}
