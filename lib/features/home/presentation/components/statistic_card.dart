import 'package:app_smartedu_3220/core/consts/app_colors.dart';
import 'package:app_smartedu_3220/core/consts/app_vectors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class StatisticCard extends StatelessWidget {
  const StatisticCard({
    super.key,
    required this.subTitle,
    required this.title,
    this.onTap,
  });

  final String subTitle;
  final String title;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: AspectRatio(
        aspectRatio: 1.8,
        child: GestureDetector(
          onTap: onTap,
          child: Stack(
            children: [
              Positioned.fill(
                child: SvgPicture.asset(AppVectors.subtract, fit: BoxFit.fill),
              ),

              Positioned(
                top: 0,
                right: 0,
                child: SvgPicture.asset(AppVectors.logo, fit: BoxFit.contain),
              ),

              Padding(
                padding: EdgeInsets.all(6.w),
                child: Icon(
                  Icons.task_alt_rounded,
                  color: BackgroundColors.backgroundBrandPrimary,
                  size: 28.w,
                ),
              ),

              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    vertical: 8.h,
                    horizontal: 12.w,
                  ),
                  child: Column(
                    spacing: 2.h,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: Theme.of(context).textTheme.titleMedium!
                            .copyWith(
                              fontWeight: FontWeight.w600,
                              color: TextColors.textBrandOnbrand,
                            ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      Text(
                        subTitle,
                        style: Theme.of(context).textTheme.bodySmall!.copyWith(
                          fontWeight: FontWeight.w500,
                          color: TextColors.textDefaultSecondary,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
