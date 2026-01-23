import 'dart:io';
import 'package:app_smartedu_3220/common/widgets/custom_cached_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../../core/consts/app_colors.dart';
import '../../../../../../common/blocs/select/select_bloc.dart';
import '../../../../../../core/utils/util_methods.dart';

class AvatarAddNewCustomer extends StatelessWidget {
  final SelectBloc<File> bloc;
  final String? urlImg;
  final bool isEnabled;

  const AvatarAddNewCustomer({
    super.key,
    required this.bloc,
    this.urlImg,
    this.isEnabled = true,
  });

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
                urlImg != null && state.value == null
                    ? ClipOval(
                        child: CircleAvatar(
                          radius: 50.r,
                          child: CustomCachedImage(
                            imagePath: urlImg,
                            width: 100.w,
                            height: 100.w,
                            fit: BoxFit.cover,
                          ),
                        ),
                      )
                    : CircleAvatar(
                        radius: 50.r,
                        backgroundColor: Colors.grey[200],
                        backgroundImage: state.value != null
                            ? FileImage(state.value!)
                            : null,
                        child: state.value == null
                            ? Icon(
                                Icons.person,
                                size: 50.w,
                                color: Colors.grey[300],
                              )
                            : null,
                      ),
                Positioned(
                  bottom: 0,
                  right: 0,
                  child: GestureDetector(
                    onTap: isEnabled
                        ? () => onPickImage(
                            context,
                            pickFromLibrary: (file) =>
                                bloc.add(Select(value: file)),
                            pickFromCamera: (file) =>
                                bloc.add(Select(value: file)),
                          )
                        : null,
                    child: CircleAvatar(
                      radius: 18.r,
                      backgroundColor: BackgroundColors.backgroundButtonPrimary,
                      child: Icon(
                        Icons.edit,
                        color: IconColors.iconButtonPrimary,
                        size: 14.w,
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
