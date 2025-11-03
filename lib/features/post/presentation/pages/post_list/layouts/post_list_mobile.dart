import 'package:app_smartedu_3220/common/blocs/select/select_bloc.dart';
import 'package:app_smartedu_3220/common/components/grid_view_posts.dart';
import 'package:app_smartedu_3220/common/widgets/appbar_with_search.dart';
import 'package:app_smartedu_3220/core/di/service_locator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PostListMobile extends StatefulWidget {
  const PostListMobile({super.key});

  @override
  State<PostListMobile> createState() => _PostListMobileState();
}

class _PostListMobileState extends State<PostListMobile> {
  final SelectBloc<bool> isSearchBloc = sl<SelectBloc<bool>>()
    ..add(Select(value: false));
  final _searchCon = TextEditingController();

  @override
  void dispose() {
    _searchCon.dispose();
    isSearchBloc.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [BlocProvider.value(value: isSearchBloc)],
      child: Scaffold(
        appBar: AppbarWithSearch(
          isSearchBloc: isSearchBloc,
          searchCon: _searchCon,
          title: 'Bài viết',
        ),
        body: SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.all(16.w),
            child: GridViewPosts(),
          ),
        ),
      ),
    );
  }
}
