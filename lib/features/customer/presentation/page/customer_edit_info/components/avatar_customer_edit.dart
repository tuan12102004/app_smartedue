import 'dart:io';
import 'package:app_smartedu_3220/common/widgets/custom_cached_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../../core/consts/app_colors.dart';
import '../../../../../../core/consts/app_images.dart';
import '../../../../../../common/blocs/select/select_bloc.dart';
import '../../customer_detail/components/customer_avatar_detail.dart';

class AvatarCustomerEdit extends StatelessWidget {
  final SelectBloc<File> bloc;

  const AvatarCustomerEdit({super.key, required this.bloc});

  Future<void> _pickImage(BuildContext context) async {
    final picker = ImagePicker();

    final pickedFile = await picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      bloc.add(Select(value: File(pickedFile.path)));
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SelectBloc<File>, SelectState<File>>(
      bloc: bloc,
      builder: (context, state) {
        return Center(
          child: SizedBox(
            width: 100.w,
            height: 100.h,
            child: Stack(
              clipBehavior: Clip.none, // Cho phép icon tràn ra ngoài
              children: [
                ClipOval(
                  child: state.value != null
                      ? Image.file(
                          state.value!,
                          width: 100.w,
                          height: 100.h,
                          fit: BoxFit.cover,
                        )
                      : CustomCachedImage(
                          fit: BoxFit.cover,
                          height: 100.h,
                          width: 100.w,
                          imagePath:
                              'https://cafebiz.cafebizcdn.vn/162123310254002176/2023/10/25/395077889-7098397910172002-7185806433740806974-n-4208-1698218520400-169821852049895214161.jpg',
                        ),
                ),
                Positioned(
                  bottom: 0,
                  right: 0,
                  child: GestureDetector(
                    onTap: () => _pickImage(context),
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
                        color: IconColors.iconButtonPrimary,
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
