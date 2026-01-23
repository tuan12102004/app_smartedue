import 'package:app_smartedu_3220/common/widgets/unfocus_widget.dart';
import 'package:app_smartedu_3220/core/layouts/responsive_layout.dart';
import 'package:app_smartedu_3220/features/post/presentation/pages/post_detail/layouts/post_detail_mobile.dart';
import 'package:flutter/material.dart';

class PostDetailPage extends StatelessWidget {
  const PostDetailPage({super.key, required this.id});
  final int id;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: UnfocusWidget(
        child: ResponsiveLayout(
          mobile: PostDetailMobile(id: id),
          desktop: PostDetailMobile(id: id),
          tablet: PostDetailMobile(id: id),
        ),
      ),
    );
  }
}
