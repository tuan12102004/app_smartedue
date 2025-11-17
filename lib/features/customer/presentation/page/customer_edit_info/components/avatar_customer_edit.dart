import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../../core/consts/app_colors.dart';
import '../../../../../../common/blocs/select/select_bloc.dart';
import '../../../../../../common/widgets/custom_cached_image.dart';
import '../../../../../../common/widgets/custom_pick_image_dialog.dart';

class AvatarCustomerEdit extends StatelessWidget {
  final SelectBloc<File?> bloc;
  final String? imageUrl;

  const AvatarCustomerEdit({
    super.key,
    required this.bloc,
    this.imageUrl,
  });
  /// Hàm chọn ảnh
  Future<void> _pickImage(BuildContext context, ImageSource source) async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: source);
    if (pickedFile != null) {
      bloc.add(Select(value: File(pickedFile.path)));
    }
  }
  /// Hiển thị dialog chọn nguồn ảnh
  void _showPickImageDialog(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (_) => CustomPickImageDialog(
        pickTextColor : Colors.white,
         cameraTextColor: TextColors.textDefaultPrimary,
        onPickFromLibrary: () async {
          Navigator.pop(context); // đóng dialog
          await _pickImage(context, ImageSource.gallery);
        },
        onTakenFromCamera: () async {
          Navigator.pop(context); // đóng dialog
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
          avatarWidget = Image.file(
            state.value!,
            width: 100.w,
            height: 100.h,
            fit: BoxFit.cover,
          );
        }
        // 🟡 Nếu chưa chọn ảnh nhưng có URL
        else if (imageUrl != null && imageUrl!.isNotEmpty) {
          avatarWidget = CustomCachedImage(
            fit: BoxFit.cover,
            height: 100.h,
            width: 100.w,
            imagePath: imageUrl!,
          );
        }
        // 🔴 Mặc định (chưa có gì)
        else {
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
                    onTap: () => _showPickImageDialog(context), // 🟢 mở dialog chọn ảnh
                    child: Container(
                      height: 28.h,
                      width: 28.w,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: BackgroundColors.backgroundButtonPrimary,
                        boxShadow: [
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
