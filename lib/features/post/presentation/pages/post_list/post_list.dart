import 'package:app_smartedu_3220/common/widgets/unfocus_widget.dart';
import 'package:app_smartedu_3220/core/layouts/responsive_layout.dart';
import 'package:app_smartedu_3220/features/post/presentation/pages/post_list/layouts/post_list_mobile.dart';
import 'package:flutter/material.dart';

class PostListPage extends StatelessWidget {
  const PostListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: UnfocusWidget(
        child: ResponsiveLayout(
          mobile: PostListMobile(),
          desktop: PostListMobile(),
          tablet: PostListMobile(),
        ),
      ),
    );
  }
}
