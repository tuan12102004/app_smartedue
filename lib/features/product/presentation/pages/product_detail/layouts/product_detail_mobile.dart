import 'package:app_smartedu_3220/common/blocs/select/select_bloc.dart';
import 'package:app_smartedu_3220/common/widgets/custom_appbar.dart';
import 'package:app_smartedu_3220/core/di/service_locator.dart';
import 'package:app_smartedu_3220/features/product/presentation/pages/product_detail/components/product_category_tag.dart';
import 'package:app_smartedu_3220/features/product/presentation/pages/product_detail/components/product_dropdown_selector.dart';
import 'package:app_smartedu_3220/features/product/presentation/pages/product_detail/components/product_image_gallery.dart';
import 'package:app_smartedu_3220/features/product/presentation/pages/product_detail/components/product_info_section.dart';
import 'package:app_smartedu_3220/features/product/presentation/pages/product_detail/components/product_name_price.dart';
import 'package:app_smartedu_3220/features/product/presentation/pages/product_detail/components/product_radio_selector.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProductDetailMobile extends StatelessWidget {
  const ProductDetailMobile({super.key});

  @override
  Widget build(BuildContext context) {
    final listImg = [
      'https://www.tigernix.com/wp-content/uploads/2023/04/Smart-Education-Vs-Traditional-Education-System-Which-Is-The-Best.jpg',
      'https://d3bat55ebwjhsf.cloudfront.net/expert-article/user_ezy-correspondent/unnamed_10.png',
      'https://littlevoices.littlelives.com/hubfs/15.1-Virtual-classrooms-software-and-school-education.jpg',
      'https://cdn.prod.website-files.com/65e5ae1fb7482afd48d22155/6706e38c47db7747b4c39894_6706e38a9bac2162b2c70d5d_Rev-ProductivityTips-1024x576.gif',
      'https://www.tigernix.com/wp-content/uploads/2023/04/Smart-Education-Vs-Traditional-Education-System-Which-Is-The-Best.jpg',
      'https://d3bat55ebwjhsf.cloudfront.net/expert-article/user_ezy-correspondent/unnamed_10.png',
      'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTL_BgTANZFIIIVFGv1FjjDYvDzygFMkufN1A&s',
    ];

    final SelectBloc<int> selectImgBloc = sl<SelectBloc<int>>()
      ..add(Select(value: 0));

    final SelectBloc<int> selectBloc = sl<SelectBloc<int>>();

    final SelectBloc<int> selectRadioBloc = sl<SelectBloc<int>>()
      ..add(Select(value: 0));

    return MultiBlocProvider(
      providers: [
        BlocProvider.value(value: selectImgBloc),
        BlocProvider.value(value: selectBloc),
        BlocProvider.value(value: selectRadioBloc),
      ],
      child: Scaffold(
        appBar: CustomAppbar(
          title: Text(
            'Chi tiết sản phẩm',
            style: Theme.of(context).textTheme.bodyLarge!.copyWith(
              color: Colors.black,
              fontWeight: FontWeight.w600,
            ),
          ),
          visibleBottom: false,
        ),
        body: SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.all(16.w),
            child: Column(
              spacing: 20.h,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ProductImageGallery(
                  selectImgBloc: selectImgBloc,
                  listImg: listImg,
                ),
                ProductCategoryTag(cateName: 'Hệ thống giáo dục K12'),
                ProductNamePrice(
                  name: 'EduConnect Pro',
                  price: '48.520.000 VND',
                ),
                ProductRadioSelector(
                  name: 'Hình thức',
                  selectRadioBloc: selectRadioBloc,
                  listChoices: ['Triển khai mới', 'Gia hạn'],
                ),
                ProductDropdownSelector(
                  name: 'Lựa chọn',
                  selectBloc: selectBloc,
                  items: {1: 'THPT', 2: 'THCS'},
                ),
                ProductInfoSection(
                  name: 'Hoa hồng cho CTV',
                  value: '4.852.000 VND - 10%',
                  fontSizeContent: 17.sp,
                  fontWeightContent: FontWeight.w600,
                ),
                ProductInfoSection(
                  name: 'Thông tin sản phẩm',
                  value:
                      "Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book. It has survived not only five centuries, but also the leap into electronic typesetting, remaining essentially unchanged.",
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
