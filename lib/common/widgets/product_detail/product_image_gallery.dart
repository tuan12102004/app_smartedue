import 'package:app_smartedu_3220/common/blocs/select/select_bloc.dart';
import 'package:app_smartedu_3220/common/entities/product/image_entity.dart';
import 'package:app_smartedu_3220/common/widgets/custom_cached_image.dart';
import 'package:app_smartedu_3220/core/consts/app_colors.dart';
import 'package:app_smartedu_3220/core/utils/util_methods.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProductImageGallery extends StatelessWidget {
  const ProductImageGallery({
    super.key,
    required this.selectImgBloc,
    required this.listImg,
  });
  final SelectBloc<int> selectImgBloc;
  final List<ImageEntity> listImg;

  @override
  Widget build(BuildContext context) {
    final kW = MediaQuery.of(context).size.width;

    return BlocBuilder<SelectBloc<int>, SelectState<int>>(
      bloc: selectImgBloc,
      builder: (context, state) {
        final indexImg = state.value ?? 0;
        return Stack(
          clipBehavior: Clip.none,
          children: [
            AspectRatio(
              aspectRatio: 16 / 9,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12.r),
                child: CustomCachedImage(
                  imagePath: getNetworkImage(
                    endPoint: listImg[indexImg].image ?? "",
                  ),
                  // fit: BoxFit.cover,
                ),
              ),
            ),
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Container(
                padding: EdgeInsets.all(8.w),
                margin: EdgeInsets.all(10.w),
                decoration: BoxDecoration(
                  color: ElementColors.elementDefaultSecondary,
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: SizedBox(
                  height: kW * 0.1,
                  child: ListView.separated(
                    shrinkWrap: true,
                    scrollDirection: Axis.horizontal,
                    itemBuilder: (context, index) {
                      return GestureDetector(
                        onTap: () => selectImgBloc.add(Select(value: index)),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(10.r),
                          child: CustomCachedImage(
                            imagePath: getNetworkImage(
                              endPoint: listImg[index].image ?? "",
                            ),
                          ),
                        ),
                      );
                    },
                    separatorBuilder: (context, index) => SizedBox(width: 8.w),
                    itemCount: listImg.length,
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
