import 'package:app_smartedu_3220/common/blocs/paginator/paginator_bloc.dart';
import 'package:app_smartedu_3220/common/blocs/select/select_bloc.dart';
import 'package:app_smartedu_3220/common/components/grid_view_posts.dart';
import 'package:app_smartedu_3220/common/widgets/appbar_with_search.dart';
import 'package:app_smartedu_3220/core/di/service_locator.dart';
import 'package:app_smartedu_3220/core/utils/util_methods.dart';
import 'package:app_smartedu_3220/features/post/domain/entity/post_entity.dart';
import 'package:app_smartedu_3220/features/post/domain/usecase/get_posts_usecase.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:toastification/toastification.dart';
import 'dart:async';

class PostListMobile extends StatefulWidget {
  const PostListMobile({super.key});

  @override
  State<PostListMobile> createState() => _PostListMobileState();
}

class _PostListMobileState extends State<PostListMobile> {
  final SelectBloc<bool> isSearchBloc = sl<SelectBloc<bool>>()
    ..add(Select(value: false));
  final _searchCon = TextEditingController();
  late final PaginatorBloc<PostEntity, String> _postPagiBloc;
  late final ScrollController _scrollCon;

  Timer? _debounce;
  String? _currentKeyword;
  bool _suppressSearchListener = false;

  final _limit = 10;

  @override
  void initState() {
    super.initState();

    _postPagiBloc = sl<PaginatorBloc<PostEntity, String>>()
      ..add(
        LoadInitial(
          usecase: sl<GetPostsUsecase>(),
          limit: _limit,
          param: _currentKeyword,
        ),
      );

    _searchCon.addListener(_onSearchChanged);

    _scrollCon = ScrollController()
      ..addListener(() {
        if (_scrollCon.position.pixels == _scrollCon.position.maxScrollExtent) {
          _loadMore();
        }
      });

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollCon.hasClients == true) {
        if (_scrollCon.position.maxScrollExtent <= 0) {
          _onLoadMoreWhenTheDataHasNotOccupiedTheEntireScreen();
        }
      }
    });
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _searchCon.removeListener(_onSearchChanged);
    _searchCon.dispose();
    isSearchBloc.close();
    _postPagiBloc.close();
    _scrollCon.dispose();
    super.dispose();
  }

  void _onSearchChanged() {
    if (_suppressSearchListener) return;

    if (_debounce?.isActive ?? false) _debounce!.cancel();

    _debounce = Timer(const Duration(milliseconds: 1500), () {
      final keyword = _searchCon.text.trim();
      _currentKeyword = keyword.isEmpty ? null : keyword;
      _loadInitial();
    });
  }

  void _loadInitial() {
    _postPagiBloc.add(
      LoadInitial(
        usecase: sl<GetPostsUsecase>(),
        limit: _limit,
        param: _currentKeyword,
      ),
    );
  }

  void _loadMore() {
    _postPagiBloc.add(
      LoadMore<PostEntity, String>(
        usecase: sl<GetPostsUsecase>(),
        limit: _limit,
        param: _currentKeyword,
      ),
    );
  }

  void _onLoadMoreWhenTheDataHasNotOccupiedTheEntireScreen() {
    if (!_scrollCon.hasClients || _scrollCon.position.maxScrollExtent > 0) {
      return;
    }
    if (_scrollCon.position.pixels == 0) {
      _loadMore();
    }
  }

  Future<void> _onRefresh() async {
    _currentKeyword = null;

    _suppressSearchListener = true;
    _debounce?.cancel();
    _searchCon.clear();
    _suppressSearchListener = false;

    _loadInitial();
    await _postPagiBloc.stream.firstWhere((s) => s.isLoading == false);
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider.value(value: isSearchBloc),
        BlocProvider.value(value: _postPagiBloc),
      ],
      child:
          BlocConsumer<
            PaginatorBloc<PostEntity, String>,
            PaginatorState<PostEntity>
          >(
            listener: (context, state) {
              if (state.failure != null) {
                showAppToast(
                  context,
                  des: state.failure!.err,
                  type: ToastificationType.error,
                );
              }
            },
            builder: (context, state) {
              if (state.isLoaded) {
                WidgetsBinding.instance.addPostFrameCallback((_) {
                  _onLoadMoreWhenTheDataHasNotOccupiedTheEntireScreen();
                });
              }

              return Scaffold(
                appBar: AppbarWithSearch(
                  isSearchBloc: isSearchBloc,
                  searchCon: _searchCon,
                  title: 'Bài viết',
                ),
                body: SafeArea(
                  child: Visibility(
                    visible:
                        state.isLoaded &&
                        state.items.isEmpty &&
                        state.items == [],
                    replacement: Visibility(
                      visible: state.failure == null,
                      replacement: Center(
                        child: Text(
                          state.failure?.err ?? '',
                          style: Theme.of(context).textTheme.labelMedium,
                        ),
                      ),
                      child: RefreshIndicator(
                        onRefresh: _onRefresh,
                        child: state.isLoading && state.items.isEmpty
                            ? const Center(child: CircularProgressIndicator())
                            : state.items.isEmpty
                            ? Center(
                                child: Text(
                                  _currentKeyword != null
                                      ? 'Không tìm thấy bài viết phù hợp'
                                      : 'Chưa có dữ liệu',
                                  style: Theme.of(
                                    context,
                                  ).textTheme.labelMedium,
                                ),
                              )
                            : SingleChildScrollView(
                                controller: _scrollCon,
                                padding: EdgeInsets.all(16.w),
                                child: GridViewPosts(postEntities: state.items),
                              ),
                      ),
                    ),
                    child: Center(
                      child: Text(
                        "Chưa có dữ liệu",
                        style: Theme.of(context).textTheme.labelMedium,
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
    );
  }
}
