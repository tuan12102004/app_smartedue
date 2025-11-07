import 'package:app_smartedu_3220/common/blocs/select/select_bloc.dart';
import 'package:app_smartedu_3220/common/widgets/custom_adaptive_button.dart';
import 'package:app_smartedu_3220/common/widgets/custom_adaptive_tap_effect.dart';
import 'package:app_smartedu_3220/common/widgets/custom_appbar.dart';
import 'package:app_smartedu_3220/common/widgets/custom_bottom_button.dart';
import 'package:app_smartedu_3220/common/widgets/product_detail/product_category_tag.dart';
import 'package:app_smartedu_3220/common/widgets/product_detail/product_dropdown_selector.dart';
import 'package:app_smartedu_3220/common/widgets/product_detail/product_image_gallery.dart';
import 'package:app_smartedu_3220/common/widgets/product_detail/product_name_price.dart';
import 'package:app_smartedu_3220/common/widgets/product_detail/product_radio_selector.dart';
import 'package:app_smartedu_3220/core/consts/app_colors.dart';
import 'package:app_smartedu_3220/core/di/service_locator.dart';
import 'package:app_smartedu_3220/features/order/presentation/pages/new_order/components/order_product_title.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class NewOrderStep2Mobile extends StatefulWidget {
  const NewOrderStep2Mobile({super.key});

  @override
  State<NewOrderStep2Mobile> createState() => _NewOrderStep2MobileState();
}

class _NewOrderStep2MobileState extends State<NewOrderStep2Mobile> {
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
            'Đơn hàng mới',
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
                Row(
                  spacing: 20.w,
                  children: [
                    Expanded(
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          color: BackgroundColors.backgroundBrandPrimary,
                          borderRadius: BorderRadius.all(Radius.circular(8.r)),
                        ),
                        child: SizedBox(height: 6.h),
                      ),
                    ),
                    Expanded(
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          color: BackgroundColors.backgroundBrandPrimary,
                          borderRadius: BorderRadius.all(Radius.circular(8.r)),
                        ),
                        child: SizedBox(height: 6.h),
                      ),
                    ),
                  ],
                ),
                Align(
                  alignment: Alignment.centerRight,
                  child: Text(
                    "Thông tin đơn hàng",
                    style: Theme.of(context).textTheme.titleMedium!.copyWith(
                      fontSize: 15.sp,
                      color: TextColors.textDefaultPrimary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),

                ListView.separated(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemBuilder: (context, index) => OrderProductTitle(
                    urlImg:
                        'https://cdn.prod.website-files.com/65e5ae1fb7482afd48d22155/6706e38c47db7747b4c39894_6706e38a9bac2162b2c70d5d_Rev-ProductivityTips-1024x576.gif',
                    productName: 'Sản phẩm 1',
                    productVariant: 'Biến thể 1',
                    productPrice: '20.600.000đ',
                    tapEdit: () {
                      showModalBottomSheet<void>(
                        context: context,
                        showDragHandle: true,
                        builder: (BuildContext context) {
                          return _buildBottomSheet();
                        },
                      );
                    },
                  ),
                  separatorBuilder: (context, index) => SizedBox(height: 20.h),
                  itemCount: 5,
                ),

                CustomAdaptiveButton(
                  onPressed: () {
                    context.push("/order/pick-product");
                  },
                  text: "Thêm sản phẩm",
                  backgroundColor: BackgroundColors.backgroundButtonSecondary,
                  textColor: TextColors.textButtonSecondary,
                  width: double.infinity,
                ),
              ],
            ),
          ),
        ),
        bottomNavigationBar: CustomBottomButton(
          child: CustomAdaptiveButton(
            onPressed: () {},
            text: "Lưu đơn hàng",
            width: double.infinity,
            textColor: TextColors.textButtonPrimary,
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
                  text: 'Cập nhật',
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
