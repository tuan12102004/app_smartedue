import 'dart:io';

import 'package:app_smartedu_3220/common/blocs/dialog_observer/dialog_observer_bloc.dart';
import 'package:app_smartedu_3220/common/enums/dialog_type.dart';
import 'package:app_smartedu_3220/common/widgets/custom_ok_cancel_dialog.dart';
import 'package:app_smartedu_3220/common/widgets/custom_ok_dialog.dart';
import 'package:app_smartedu_3220/common/widgets/custom_pick_image_dialog.dart';
import 'package:app_smartedu_3220/core/consts/app_colors.dart';
import 'package:app_smartedu_3220/core/services/shared_prefs_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:toastification/toastification.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:permission_handler/permission_handler.dart';

import '../di/service_locator.dart';

// Close the app
void onCloseTheApp(BuildContext context) {
  showAppDialog(
    context,
    title: 'Thoát',
    content: 'Bạn chắc chắn muốn thoát ứng dụng?',
    confirmText: 'Thoát',
    onConfirm: () => SystemNavigator.pop(),
  );
}

// Get display text
String getDisplayText(BuildContext context, String? text, {String? fallback}) {
  if (text == null || text.trim().isEmpty) {
    return fallback ?? 'Chưa có';
  }
  return text;
}

// Make phone call
Future<void> makePhoneCall(
  BuildContext context, {
  required String phoneNumber,
}) async {
  try {
    final Uri phoneUrl = Uri(scheme: 'tel', path: phoneNumber);
    if (await canLaunchUrl(phoneUrl)) {
      await launchUrl(phoneUrl);
    } else {
      if (context.mounted) {
        showAppToast(
          context,
          des: 'Tạo cuộc gọi thất bại',
          type: ToastificationType.error,
        );
      }
    }
  } catch (e) {
    if (context.mounted) {
      showAppToast(
        context,
        des: 'Tạo cuộc gọi thất bại',
        type: ToastificationType.error,
      );
    }
  }
}

// Copy
Future<void> onCopy(BuildContext context, {required String content}) async {
  await Clipboard.setData(ClipboardData(text: content));
  if (context.mounted) {
    if (context.mounted) {
      showAppToast(context, des: 'Sao chép thành công');
    }
  }
}

// Vibrate
// Future<void> onVibrate() async {
//   if (await Vibration.hasVibrator()) {
//     Vibration.vibrate(duration: 50, amplitude: 128);
//   }
// }

// Open the google map
// Future<void> openGoogleMap(
//   BuildContext context, {
//   required double latitude,
//   required double longtitude,
// }) async {
//   try {
//     final Uri googleMapUrl = Uri.parse(
//       'https://www.google.com/maps/search/?api=1&query=$latitude,$longtitude',
//     );

//     if (await canLaunchUrl(googleMapUrl)) {
//       await launchUrl(googleMapUrl);
//     } else {
//       if (context.mounted) {
//         showAppToast(
//           context,
//           des: 'Mở bản đồ thất bại',
//           type: ToastificationType.error,
//         );
//       }
//     }
//   } catch (e) {
//     if (context.mounted) {
//       showAppToast(
//         context,
//         des: 'Mở bản đồ thất bại',
//         type: ToastificationType.error,
//       );
//     }
//   }
// }

// Show model bottom sheet
void openModelBottomSheet(
  BuildContext context,
  bool showDragHandle,
  Widget child,
) {
  showModalBottomSheet(
    context: context,
    constraints: BoxConstraints(minWidth: double.infinity),
    showDragHandle: showDragHandle,
    isScrollControlled: true,
    builder: (_) => child,
  );
}

// Pick date
Future<DateTime?> pickDate({
  required BuildContext context,
  DateTime? initialDate,
  DateTime? firstDate,
  DateTime? lastDate,
}) async {
  try {
    DateTime? result = await showDatePicker(
      context: context,
      locale: Localizations.localeOf(context),
      initialDate: initialDate ?? DateTime.now(),
      firstDate: firstDate ?? DateTime(DateTime.now().year - 5),
      lastDate: lastDate ?? DateTime(DateTime.now().year + 5),
      confirmText: 'Chọn',
      cancelText: 'Hủy',
      barrierDismissible: false,
    );
    return result;
  } catch (e) {
    return null;
  }
}

// Pick image
Future<File?> _pickImage(
  BuildContext context, {
  ImageSource imageSource = ImageSource.gallery,
}) async {
  try {
    final ImagePicker picker = ImagePicker();
    XFile? pickedFile;

    if (imageSource == ImageSource.gallery) {
      // Pick an image.
      pickedFile = await picker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 70,
      );
    } else {
      // Capture a photo.
      pickedFile = await picker.pickImage(
        source: ImageSource.camera,
        imageQuality: 70,
      );
    }
    if (pickedFile == null) {
      return null;
    }
    return File(pickedFile.path);
  } catch (e) {
    return null;
  }
}

Future<dynamic> onPickImage(
  BuildContext context, {
  required void Function(File file) pickFromLibrary,
  required void Function(File file) pickFromCamera,
}) {
  return showModalBottomSheet(
    context: context,
    constraints: BoxConstraints(maxWidth: double.infinity),
    builder: (context) => CustomPickImageDialog(
      pickTextColor: Colors.white,
      cameraTextColor: TextColors.textDefaultPrimary,
      onPickFromLibrary: () async {
        final result = await _pickImage(context);
        if (result != null && context.mounted) {
          context.pop();
          pickFromLibrary(result);
        }
      },
      onTakenFromCamera: () async {
        PermissionStatus status = await Permission.camera.status;
        if (status == PermissionStatus.denied) {
          status = await Permission.camera.request();
          if (status == PermissionStatus.denied ||
              status == PermissionStatus.permanentlyDenied) {
            return;
          }
        } else if (context.mounted &&
            (status == PermissionStatus.denied ||
                status == PermissionStatus.permanentlyDenied)) {
          showAppDialog(
            context,
            title: "Yêu cầu cấp quyền",
            content: "Bạn cần cấp quyền camera và thư viện ảnh để tiếp tục.",
            type: DialogType.okCancel,
            confirmText: "Mở Settings",
            cancelText: "Hủy",
            onConfirm: () async => await openAppSettings(),
          );
          return;
        }
        final result = await _pickImage(
          context,
          imageSource: ImageSource.camera,
        );
        if (result != null && context.mounted) {
          context.pop();
          pickFromCamera(result);
        }
      },
    ),
  );
}

// Send SMS
Future<void> sendSMS(
  BuildContext context, {
  required String phoneNumber,
  required String message,
}) async {
  try {
    final Uri smsUrl = Uri(
      scheme: 'sms',
      path: phoneNumber,
      queryParameters: {'body': message},
    );
    if (await canLaunchUrl(smsUrl)) {
      await launchUrl(smsUrl);
    } else {
      if (context.mounted) {
        showAppToast(
          context,
          des: 'Gửi tin nhắn thất bại',
          type: ToastificationType.error,
        );
      }
    }
  } catch (e) {
    if (context.mounted) {
      if (context.mounted) {
        showAppToast(
          context,
          des: 'Gửi tin nhắn thất bại',
          type: ToastificationType.error,
        );
      }
    }
  }
}

// Send Email
Future<void> sendEmail(BuildContext context, {required String email}) async {
  try {
    final Uri emailUrl = Uri(
      scheme: "mailto",
      path: email,
      queryParameters: {'subject': 'Title', 'body': 'Content'},
    );
    // if (await canLaunchUrl(emailUrl)) {
    //   await launchUrl(emailUrl);
    // } else {
    //   if (context.mounted) {
    //     showAppToast(
    //       context,
    //       des: 'Không thể gửi mail',
    //       type: ToastificationType.error,
    //     );
    //   }
    // }
    await launchUrl(emailUrl);
  } catch (e) {
    if (context.mounted) {
      showAppToast(
        context,
        des: 'Không thể gửi mail',
        type: ToastificationType.error,
      );
    }
  }
}

// Show app loading
void showAppLoading(BuildContext context, {double? size}) async {
  sl<DialogObserverBloc>().add(const OpenTheDialog());
  await showGeneralDialog(
    context: context,
    barrierLabel: "loading",
    barrierColor: Colors.black87,
    pageBuilder: (context, _, __) => LoadingAnimationWidget.dotsTriangle(
      color: ColorRamp.danube500,
      size: size ?? 50.sp,
    ),
  ).then((_) => sl<DialogObserverBloc>().add(const CloseTheDialog()));
}

// Show app dialog
Future<void> showAppDialog(
  BuildContext context, {
  required String title,
  required String content,
  DialogType type = DialogType.okCancel,
  VoidCallback? onCancel,
  VoidCallback? onConfirm,
  String? cancelText,
  String? confirmText,
  Color? cancelColor,
  Color? confirmColor,
}) async {
  sl<DialogObserverBloc>().add(const OpenTheDialog());
  await showAdaptiveDialog(
    barrierDismissible: false,
    context: context,
    builder: (context) => PopScope(
      canPop: false,
      child: Visibility(
        visible: type == DialogType.ok,
        replacement: CustomOkCancelDialog(
          title: title,
          content: content,
          cancelColor: cancelColor,
          cancelText: cancelText,
          confirmColor: confirmColor,
          confirmText: confirmText,
          onCancel: onCancel,
          onConfirm: onConfirm,
        ),
        child: CustomOkDialog(
          title: title,
          content: content,
          confirmColor: confirmColor,
          confirmText: confirmText,
          onConfirm: onConfirm,
        ),
      ),
    ),
  ).then((_) => sl<DialogObserverBloc>().add(const CloseTheDialog()));
}

// Show app developing dialog
Future<void> showDevelopingDialog(
  BuildContext context, {
  VoidCallback? onConfirm,
  String? confirmText,
  Color? confirmColor,
}) async {
  sl<DialogObserverBloc>().add(const OpenTheDialog());
  await showAdaptiveDialog(
    barrierDismissible: false,
    context: context,
    builder: (context) => PopScope(
      canPop: false,
      child: CustomOkDialog(
        title: 'Thông báo',
        content: 'Tính năng đang phát triển',
        confirmColor: confirmColor,
        confirmText: confirmText,
        onConfirm: onConfirm,
      ),
    ),
  ).then((_) => sl<DialogObserverBloc>().add(const CloseTheDialog()));
}

// Show app toast
void showAppToast(
  BuildContext context, {
  String title = 'Thông báo',
  String des = 'Thông báo',
  ToastificationType type = ToastificationType.success,
}) {
  toastification.show(
    context: context,
    type: type,
    style: ToastificationStyle.minimal,
    title: Text(title),
    description: Text(des),
    alignment: Alignment.topLeft,
    autoCloseDuration: const Duration(seconds: 2),
    borderRadius: BorderRadius.circular(12.r),
    showProgressBar: true,
    dragToClose: true,
  );
}

// Logout
void onLogout(
  BuildContext context, {
  DialogType type = DialogType.okCancel,
}) async {
  await showAppDialog(
    context,
    title: 'Đăng xuất',
    content: 'Bạn muốn đăng xuất',
    cancelColor: TextColors.textBrandSecondary,
    confirmColor: TextColors.textBrandPrimary,
    onConfirm: () async {
      sl<SharedPrefsService>().clearLocalData();
      await resetDi();
      if (context.mounted) {
        context.go('/auth/login');
      }
    },
    type: type,
  );
}

// Delete account
void onDeleteAccount(
  BuildContext context, {
  DialogType type = DialogType.okCancel,
}) async {
  await showAppDialog(
    context,
    title: 'Xóa tài khoản',
    content: 'Bạn muốn xóa tài khoản?',
    cancelColor: TextColors.textBrandSecondary,
    confirmColor: TextColors.textBrandPrimary,
    onConfirm: () async {
      sl<SharedPrefsService>().clearLocalData();
      await resetDi();
      if (context.mounted) {
        context.go('/auth/login');
      }
    },
    type: type,
  );
}

Future<void> openLink({
  required BuildContext context,
  required String link,
}) async {
  try {
    await launchUrl(Uri.parse(link));
  } catch (e) {
    if (!context.mounted) return;
    showAppToast(
      context,
      title: 'Mở link thất bại',
      type: ToastificationType.error,
    );
  }
}

String getNetworkImage({required String endPoint}) {
  return 'https://3220.lientrinhmrow.com$endPoint';
}

String formatCurrency(double amount) {
  final NumberFormat formatter = NumberFormat.currency(
    locale: 'vi_VN',
    symbol: 'VND',
  );
  return formatter.format(amount);
}
