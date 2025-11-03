import 'package:flutter/material.dart';
import 'package:app_smartedu_3220/common/widgets/prototype_height.dart';
import 'package:app_smartedu_3220/features/product/presentation/pages/product_list/components/category_item.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CategoryListSection extends StatelessWidget {
  const CategoryListSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: 8.h, bottom: 8.h, left: 16.w),
      child: PrototypeHeight(
        prototype: CategoryItem(title: 'title', isSelected: true),
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          itemBuilder: (context, index) => CategoryItem(
            title: 'Quản lý học tập',
            isSelected: index % 2 == 0,
          ),
          separatorBuilder: (context, index) => SizedBox(width: 12.w),
          itemCount: 4,
        ),
      ),
    );
  }
}
