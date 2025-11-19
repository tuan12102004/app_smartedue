import 'package:app_smartedu_3220/common/components/product_card.dart';
import 'package:app_smartedu_3220/common/widgets/custom_adaptive_tap_effect.dart';
import 'package:app_smartedu_3220/common/widgets/prototype_height.dart';
import 'package:app_smartedu_3220/core/consts/app_colors.dart';
import 'package:app_smartedu_3220/features/home/presentation/blocs/home/home_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class HomeProductsSection extends StatelessWidget {
  const HomeProductsSection({super.key, this.onSeeMore});
  final VoidCallback? onSeeMore;

  @override
  Widget build(BuildContext context) {
    final productFeatured = context.read<HomeBloc>().state.productFeatured;

    return productFeatured != null && productFeatured.isNotEmpty
        ? Column(
            spacing: 12.h,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Sản phẩm',
                    style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                      fontSize: 17.sp,
                      fontWeight: FontWeight.w600,
                      color: TextColors.textDefaultPrimary,
                    ),
                  ),
                  CustomAdaptiveTapEffect(
                    onPressed: onSeeMore ?? () {},
                    child: Text(
                      'Xem thêm',
                      style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                        fontSize: 15.sp,
                        fontWeight: FontWeight.w400,
                        color: TextColors.textButtonPlain,
                      ),
                    ),
                  ),
                ],
              ),
              PrototypeHeight(
                prototype: ProductCard(
                  urlImg:
                      'https://www.tigernix.com/wp-content/uploads/2023/04/Smart-Education-Vs-Traditional-Education-System-Which-Is-The-Best.jpg',
                  title: 'EduConnect Pro',
                  description:
                      'Nền tảng quản lý & phân phối nội dung học tập số cho trường học, trung tâm đào tạo và doanh nghiệp.',
                  onPressedViewDetail: () {},
                  onPressedAddNew: () {},
                  width: ScreenUtil().screenWidth * 0.65,
                  isPick: false,
                ),
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemBuilder: (context, index) => ProductCard(
                    urlImg: productFeatured[index].avatar ?? "",
                    title: productFeatured[index].name ?? "Chưa có",
                    description: productFeatured[index].desc ?? "Chưa có",
                    onPressedAddNew: () {},
                    onPressedViewDetail: () {
                      context.push(
                        '/home/product-detail',
                        extra: {'id': productFeatured[index].id},
                      );
                    },
                    width: ScreenUtil().screenWidth * 0.65,
                    isPick: false,
                  ),
                  separatorBuilder: (context, index) => SizedBox(width: 20.w),
                  itemCount: productFeatured.length,
                ),
              ),
            ],
          )
        : Center(
            child: Text(
              'Chưa có dữ liệu',
              style: Theme.of(context).textTheme.titleMedium,
            ),
          );
  }
}
