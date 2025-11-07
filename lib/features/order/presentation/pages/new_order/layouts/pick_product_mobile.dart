import 'package:app_smartedu_3220/common/blocs/select/select_bloc.dart';
import 'package:app_smartedu_3220/common/widgets/custom_adaptive_button.dart';
import 'package:app_smartedu_3220/common/widgets/custom_adaptive_tap_effect.dart';
import 'package:app_smartedu_3220/common/widgets/custom_appbar.dart';
import 'package:app_smartedu_3220/common/widgets/custom_input_field.dart';
import 'package:app_smartedu_3220/common/widgets/product_detail/product_category_tag.dart';
import 'package:app_smartedu_3220/common/widgets/product_detail/product_dropdown_selector.dart';
import 'package:app_smartedu_3220/common/widgets/product_detail/product_image_gallery.dart';
import 'package:app_smartedu_3220/common/widgets/product_detail/product_name_price.dart';
import 'package:app_smartedu_3220/common/widgets/product_detail/product_radio_selector.dart';
import 'package:app_smartedu_3220/common/widgets/product_list/category_list_section.dart';
import 'package:app_smartedu_3220/common/widgets/product_list/product_list_section.dart';
import 'package:app_smartedu_3220/core/consts/app_colors.dart';
import 'package:app_smartedu_3220/core/di/service_locator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class PickProductMobile extends StatefulWidget {
  const PickProductMobile({super.key});

  @override
  State<PickProductMobile> createState() => _PickProductMobileState();
}

class _PickProductMobileState extends State<PickProductMobile> {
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

  @override
  void dispose() {
    selectImgBloc.close();
    selectBloc.close();
    selectRadioBloc.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider.value(value: selectImgBloc),
        BlocProvider.value(value: selectBloc),
        BlocProvider.value(value: selectRadioBloc),
      ],
      child: Scaffold(
        appBar: CustomAppbar(
          title: Text(
            'Thêm sản phẩm',
            style: Theme.of(context).textTheme.bodyLarge!.copyWith(
              color: Colors.black,
              fontWeight: FontWeight.w600,
            ),
          ),
          visibleBottom: false,
        ),
        body: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              spacing: 20.h,
              children: [
                Padding(
                  padding: EdgeInsets.only(top: 16.w, left: 16.w, right: 16.w),
                  child: CustomInputField(
                    hintText: 'Tìm tên, mã sản phẩm',
                    prefixIcon: Icon(
                      Icons.search_rounded,
                      color: IconColors.iconDefaultSecondary,
                    ),
                    fillColor: ElementColors.elementDefaultQuaternary,
                    onChanged: (value) {},
                  ),
                ),
                CategoryListSection(),
                ProductListSection(
                  isPick: true,
                  onPressed: () {
                    showModalBottomSheet<void>(
                      context: context,
                      showDragHandle: true,
                      builder: (BuildContext context) {
                        return _buildBottomSheet();
                      },
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBottomSheet() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      width: double.infinity,
      decoration: BoxDecoration(
        color: BackgroundColors.backgroundBottomSheetDefault,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(12.r),
          topRight: Radius.circular(12.r),
        ),
      ),
      child: SingleChildScrollView(
        child: Column(
          spacing: 24.h,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Sản phẩm",
                  style: Theme.of(context).textTheme.titleLarge!.copyWith(
                    fontWeight: FontWeight.w700,
                    color: TextColors.textDefaultPrimary,
                  ),
                ),
                CustomAdaptiveTapEffect(
                  onPressed: () {
                    context.pop();
                  },
                  child: CircleAvatar(
                    backgroundColor: ElementColors.elementDefaultTertiary,
                    child: Icon(
                      Icons.close_rounded,
                      color: IconColors.iconDefaultSecondary,
                    ),
                  ),
                ),
              ],
            ),
            Column(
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

                CustomAdaptiveButton(
                  onPressed: () {},
                  text: 'Thêm',
                  width: double.infinity,
                  textColor: TextColors.textButtonPrimary,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
