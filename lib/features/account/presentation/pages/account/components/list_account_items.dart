import 'package:app_smartedu_3220/features/account/presentation/pages/account/widgets/account_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class ListAccountItems extends StatelessWidget {
  const ListAccountItems({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 12.h,
      children: [
        AccountItem(
          onPressed: () {
            context.push('/account/profile');
          },
          icon: Icons.person,
          title: 'Tài khoản và bảo mật',
        ),
        AccountItem(
          onPressed: () {
            context.push('/account/policy');
          },
          icon: Icons.article_rounded,
          title: 'Điều khoản và chính sách',
        ),
        AccountItem(
          onPressed: () {
            context.push('/account/faq');
          },
          icon: Icons.question_answer_rounded,
          title: 'Câu hỏi thường gặp',
        ),
        AccountItem(
          onPressed: () {
            context.push('/account/about-us');
          },
          icon: Icons.supervised_user_circle,
          title: 'Giới thiệu',
        ),
        AccountItem(
          onPressed: () {
            context.push('/account/contact');
          },
          icon: Icons.call_rounded,
          title: 'Liên hệ hỗ trợ',
        ),
      ],
    );
  }
}
