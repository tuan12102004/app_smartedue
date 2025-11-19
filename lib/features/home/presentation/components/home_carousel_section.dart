import 'package:app_smartedu_3220/common/blocs/select/select_bloc.dart';
import 'package:app_smartedu_3220/common/widgets/custom_cached_image.dart';
import 'package:app_smartedu_3220/core/consts/app_colors.dart';
import 'package:app_smartedu_3220/core/utils/util_methods.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HomeCarouselSection extends StatelessWidget {
  const HomeCarouselSection({super.key, required this.listImg});
  final List<String> listImg;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SelectBloc<int>, SelectState<int>>(
      builder: (context, currentIndex) {
        return Visibility(
          visible: listImg.isNotEmpty || listImg != [],
          child: Column(
            spacing: 12.h,
            children: [
              CarouselSlider.builder(
                itemCount: listImg.length,
                itemBuilder: (context, index, realIndex) {
                  return ClipRRect(
                    borderRadius: BorderRadius.circular(12.r),
                    child: CustomCachedImage(
                      imagePath: getNetworkImage(endPoint: listImg[index]),
                      fit: BoxFit.cover,
                    ),
                  );
                },
                options: CarouselOptions(
                  autoPlay: true,
                  enableInfiniteScroll: false,
                  enlargeCenterPage: true,
                  viewportFraction: 0.8,
                  aspectRatio: 16 / 9,
                  onPageChanged: (index, reason) {
                    context.read<SelectBloc<int>>().add(Select(value: index));
                  },
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                spacing: 8.w,
                children: listImg.asMap().entries.map((entry) {
                  return AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    width: currentIndex.value == entry.key ? 24.w : 8.w,
                    height: 8.w,
                    margin: EdgeInsets.symmetric(horizontal: 4.w),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8.r),
                      color: currentIndex.value == entry.key
                          ? BackgroundColors.backgroundBrandPrimary
                          : BackgroundColors.backgroundBrandTertiary,
                    ),
                  );
                }).toList(),
              ),
            ],
          ),
        );
      },
    );
  }
}
