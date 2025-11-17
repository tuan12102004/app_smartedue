import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:toastification/toastification.dart';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import '../../../../../../core/consts/app_colors.dart';
import '../../../../../../common/blocs/select/select_bloc.dart';
import '../../../../../../common/widgets/custom_cached_image.dart';
import '../../../../../../common/widgets/custom_pick_image_dialog.dart';
import '../../../../../../core/utils/util_methods.dart';

class AvatarCustomerEdit extends StatelessWidget {
  final SelectBloc<File?> bloc;
  final String? imageUrl;

  const AvatarCustomerEdit({
    super.key,
    required this.bloc,
    this.imageUrl,
  });

  Future<void> _pickImage(BuildContext context, ImageSource source) async {
    try {
      //  Pick image
      final picker = ImagePicker();
      final pickedFile = await picker.pickImage(
        source: source,
        maxWidth: 1024,
        maxHeight: 1024,
        imageQuality: 70,
      );

      if (pickedFile == null) {
        return;
      }
      //  Ghi file vào temp folder
      final tempDir = await getTemporaryDirectory();
      final fileName = '${DateTime.now().millisecondsSinceEpoch}_${basename(pickedFile.path)}';
      final tempFile = File('${tempDir.path}/$fileName');
      // Dùng saveTo (camera đôi khi cần) hoặc writeAsBytes
      await pickedFile.saveTo(tempFile.path);
      //  Retry nếu file chưa sẵn sàng
      int retries = 0;
      while ((!tempFile.existsSync() || tempFile.lengthSync() == 0) && retries < 5) {
        await Future.delayed(const Duration(milliseconds: 200));
        retries++;
      }
      if (!tempFile.existsSync() || tempFile.lengthSync() == 0) {
        showAppToast(context,
            des: 'Ảnh chưa sẵn sàng, thử lại',
            type: ToastificationType.error);
        return;
      }
      //  Cập nhật bloc avatar
      bloc.add(Select(value: tempFile));

    } catch (e, st) {
      showAppToast(context,
          des: 'Không thể xử lý ảnh, thử lại',
          type: ToastificationType.error);
    }
  }

  void _showPickImageDialog(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (_) => CustomPickImageDialog(
        pickTextColor: Colors.white,
        cameraTextColor: TextColors.textDefaultPrimary,
        onPickFromLibrary: () async {
          Navigator.pop(context);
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
    return BlocBuilder<SelectBloc<File?>, SelectState<File?>>(
      bloc: bloc,
      builder: (context, state) {
        Widget avatarWidget;

        if (state.value != null) {
          // Ảnh đã chọn từ bloc
          avatarWidget = Image.file(
            state.value!,
            width: 100.w,
            height: 100.h,
            fit: BoxFit.cover,
          );
        } else if (imageUrl != null && imageUrl!.isNotEmpty) {
          // Ảnh URL cũ
          avatarWidget = CustomCachedImage(
            fit: BoxFit.cover,
            height: 100.h,
            width: 100.w,
            imagePath: imageUrl!,
          );
        } else {
          // Mặc định
          avatarWidget = Container(
            width: 100.w,
            height: 100.h,
            color: Colors.grey[300],
            child: Icon(Icons.person, size: 40.w, color: Colors.white),
          );
        }

        return Center(
          child: SizedBox(
            width: 100.w,
            height: 100.h,
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                ClipOval(child: avatarWidget),
                Positioned(
                  bottom: 0,
                  right: 0,
                  child: GestureDetector(
                    onTap: () => _showPickImageDialog(context),
                    child: Container(
                      height: 28.h,
                      width: 28.w,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: BackgroundColors.backgroundButtonPrimary,
                        boxShadow: const [
                          BoxShadow(
                            color: Colors.black26,
                            blurRadius: 3,
                            offset: Offset(0, 1),
                          ),
                        ],
                      ),
                      child: Icon(
                        Icons.edit,
                        color: Colors.white,
                        size: 18.w,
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
