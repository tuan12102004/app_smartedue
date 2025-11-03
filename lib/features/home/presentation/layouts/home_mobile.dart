import 'package:app_smartedu_3220/common/blocs/select/select_bloc.dart';
import 'package:app_smartedu_3220/core/di/service_locator.dart';
import 'package:app_smartedu_3220/features/home/presentation/components/home_app_bar.dart';
import 'package:app_smartedu_3220/features/home/presentation/components/home_carousel_section.dart';
import 'package:app_smartedu_3220/features/home/presentation/components/home_posts_section.dart';
import 'package:app_smartedu_3220/features/home/presentation/components/home_products_section.dart';
import 'package:app_smartedu_3220/features/home/presentation/components/home_statistics_section.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class HomeMobile extends StatelessWidget {
  const HomeMobile({super.key});

  @override
  Widget build(BuildContext context) {
    final listImg = [
      'https://www.tigernix.com/wp-content/uploads/2023/04/Smart-Education-Vs-Traditional-Education-System-Which-Is-The-Best.jpg',
      'https://d3bat55ebwjhsf.cloudfront.net/expert-article/user_ezy-correspondent/unnamed_10.png',
      'https://littlevoices.littlelives.com/hubfs/15.1-Virtual-classrooms-software-and-school-education.jpg',
      'https://cdn.prod.website-files.com/65e5ae1fb7482afd48d22155/6706e38c47db7747b4c39894_6706e38a9bac2162b2c70d5d_Rev-ProductivityTips-1024x576.gif',
    ];

    return MultiBlocProvider(
      providers: [BlocProvider(create: (context) => sl<SelectBloc<int>>())],
      child: Scaffold(
        body: SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.all(16.w),
            child: Column(
              spacing: 20.h,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                HomeAppBar(
                  userName: 'Nguyễn Văn A',
                  onNotificationTap: () => context.push('/home/notification'),
                ),

                HomeCarouselSection(listImg: listImg),

                HomeStatisticsSection(),

                HomeProductsSection(
                  onSeeMore: () => context.push('/home/product-list'),
                ),

                HomePostsSection(
                  onSeeMore: () => context.push('/home/post-list'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
