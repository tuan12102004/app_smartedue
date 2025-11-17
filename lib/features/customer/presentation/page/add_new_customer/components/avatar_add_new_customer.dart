import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../../core/consts/app_colors.dart';
import '../../../../../../common/blocs/select/select_bloc.dart';
import '../../../../../../common/widgets/custom_pick_image_dialog.dart'; // 🟢 import dialog chọn ảnh

class AvatarAddNewCustomer extends StatelessWidget {
  final SelectBloc<File> bloc;

  const AvatarAddNewCustomer({super.key, required this.bloc});

  Future<void> _pickImage(BuildContext context, ImageSource source) async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: source);
    if (pickedFile != null) {
      bloc.add(Select(value: File(pickedFile.path)));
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
          Navigator.pop(context); // đóng dialog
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
