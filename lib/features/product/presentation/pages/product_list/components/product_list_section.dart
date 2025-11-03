import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:app_smartedu_3220/common/components/product_card.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ProductListSection extends StatelessWidget {
  const ProductListSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(16.w),
      child: Column(
        spacing: 20.h,
        children: List.generate(
          5,
          (index) => ProductCard(
            urlImg:
                'https://cdn.prod.website-files.com/65e5ae1fb7482afd48d22155/6706e38c47db7747b4c39894_6706e38a9bac2162b2c70d5d_Rev-ProductivityTips-1024x576.gif',
            title: 'EduConnect Pro',
            description:
                'Nền tảng quản lý & phân phối nội dung học tập số cho trường học, trung tâm đào tạo và doanh nghiệp.',
            onPressed: () {context.push('/home/product-detail', extra: {'id': 1});},
            width: double.infinity,
          ),
        ),
      ),
    );
  }
}
