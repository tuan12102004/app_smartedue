import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:toastification/toastification.dart';
import '../../../../../../core/consts/app_colors.dart';
import '../../../../../../common/blocs/select/select_bloc.dart';
import '../../../../../../common/widgets/custom_pick_image_dialog.dart'; // 🟢 import dialog chọn ảnh
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';

import '../../../../../../core/utils/util_methods.dart';
class AvatarAddNewCustomer extends StatelessWidget {
  final SelectBloc<File> bloc;

  const AvatarAddNewCustomer({super.key, required this.bloc});

  Future<void> _pickImage(BuildContext context, ImageSource source) async {
    try {
      // 🔹 Pick ảnh với resize + nén
      final picker = ImagePicker();
      final pickedFile = await picker.pickImage(
        source: source,
        maxWidth: 1024,     // resize chiều ngang
        maxHeight: 1024,    // resize chiều dọc
        imageQuality: 70,   // nén 70%
      );

      if (pickedFile == null) return;

      // 🔹 Đọc bytes từ file đã nén
      Uint8List bytes = await pickedFile.readAsBytes();
      if (bytes.isEmpty) {
        showAppToast(
          context,
          des: 'Ảnh chưa sẵn sàng, thử lại',
          type: ToastificationType.error,
        );
        return;
      }

      // 🔹 Lưu vào temp file
      final tempDir = await getTemporaryDirectory();
      final fileName = '${DateTime.now().millisecondsSinceEpoch}_${basename(pickedFile.path)}';
      final tempFile = File('${tempDir.path}/$fileName');
      await tempFile.writeAsBytes(bytes);

      // 🔹 Cập nhật bloc
      bloc.add(Select(value: tempFile));
    } catch (e) {
      showAppToast(
        context,
        des: 'Không thể xử lý ảnh, thử lại',
        type: ToastificationType.error,
      );
    }
  }

  void _showPickImageDialog(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (_) => CustomPickImageDialog(
         pickTextColor: Colors.white,
        cameraTextColor : TextColors.textDefaultPrimary,
        onPickFromLibrary: () async {
          Navigator.pop(context); // đóng dialog
          await _pickImage(context, ImageSource.gallery);
        },
        onTakenFromCamera: () async {
          Navigator.pop(context);
          await _pickImage(context, ImageSource.camera);
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SelectBloc<File>, SelectState<File>>(
      bloc: bloc,
      builder: (context, state) {
        return Container(
          width: 100.w,
          height: 100.h,
          margin: EdgeInsets.symmetric(vertical: 16.h),
          child: Center(
            child: Stack(
              children: [
                CircleAvatar(
                  radius: 50.r,
                  backgroundColor: Colors.grey[200],
                  backgroundImage:
                  state.value != null ? FileImage(state.value!) : null,
                  child: state.value == null
                      ? Icon(Icons.person, size: 80.w, color: Colors.grey[300])
                      : null,
                ),
                Positioned(
                  bottom: 0,
                  right: 0,
                  child: GestureDetector(
                    onTap: () => _showPickImageDialog(context), // 🟢 mở dialog chọn ảnh
                    child: Container(
                      height: 24.h,
                      width: 24.w,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20.r),
                        color: BackgroundColors.backgroundButtonPrimary,
                      ),
                      child: Icon(
                        Icons.edit,
                        color: IconColors.iconButtonPrimary,
                        size: 20.w,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
