import 'dart:async';

import 'package:app_smartedu_3220/common/blocs/paginator/paginator_bloc.dart';
import 'package:app_smartedu_3220/common/blocs/select/select_bloc.dart';
import 'package:app_smartedu_3220/common/widgets/custom_adaptive_button.dart';
import 'package:app_smartedu_3220/common/widgets/custom_adaptive_tap_effect.dart';
import 'package:app_smartedu_3220/common/widgets/custom_appbar.dart';
import 'package:app_smartedu_3220/common/widgets/custom_search_field.dart';
import 'package:app_smartedu_3220/core/consts/app_colors.dart';
import 'package:app_smartedu_3220/core/di/service_locator.dart';
import 'package:app_smartedu_3220/core/utils/util_methods.dart';
import 'package:app_smartedu_3220/features/account/domain/entities/general/support_entity.dart';
import 'package:app_smartedu_3220/features/account/domain/usecases/get_supports_usecase.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:toastification/toastification.dart';

class FaqMobile extends StatefulWidget {
  const FaqMobile({super.key});

  @override
  State<FaqMobile> createState() => _FaqMobileState();
}

class _FaqMobileState extends State<FaqMobile> {
  final SelectBloc<bool> isSearchBloc = sl<SelectBloc<bool>>()
    ..add(Select(value: false));
  final _searchCon = TextEditingController();
  late final PaginatorBloc<SupportEntity, String> _supportBloc;
  late final ScrollController _scrollCon;

  Timer? _debounce;
  String? _currentKeyword;
  bool _suppressSearchListener = false;

  final _limit = 10;

  @override
  void initState() {
    _supportBloc = sl<PaginatorBloc<SupportEntity, String>>()
      ..add(
        LoadInitial(
          usecase: sl<GetSupportsUsecase>(),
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
    super.initState();
  }

  void _loadInitial() {
    _supportBloc.add(
      LoadInitial(
        usecase: sl<GetSupportsUsecase>(),
        limit: _limit,
        param: _currentKeyword,
      ),
    );
  }

  void _loadMore() {
    _supportBloc.add(
      LoadMore<SupportEntity, String>(
        usecase: sl<GetSupportsUsecase>(),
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

  void _onSearchChanged() {
    if (_suppressSearchListener) return;

    if (_debounce?.isActive ?? false) _debounce!.cancel();

    _debounce = Timer(const Duration(milliseconds: 1500), () {
      final keyword = _searchCon.text.trim();
      _currentKeyword = keyword.isEmpty ? null : keyword;
      _loadInitial();
    });
  }

  Future<void> _onRefresh() async {
    _currentKeyword = null;

    _suppressSearchListener = true;
    _debounce?.cancel();
    _searchCon.clear();
    _suppressSearchListener = false;

    _loadInitial();
    await _supportBloc.stream.firstWhere((s) => s.isLoading == false);
  }

  @override
  void dispose() {
    _supportBloc.close();
    _debounce?.cancel();
    _searchCon.removeListener(_onSearchChanged);
    _searchCon.dispose();
    isSearchBloc.close();
    _scrollCon.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider.value(value: isSearchBloc),
        BlocProvider.value(value: _supportBloc),
      ],
      child:
          BlocConsumer<
            PaginatorBloc<SupportEntity, String>,
            PaginatorState<SupportEntity>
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
                appBar: CustomAppbar(
                  title: Text(
                    'Câu hỏi thường gặp',
                    style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                      color: Colors.black,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  visibleBottom: false,
                ),
                body: Visibility(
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
                    child: SafeArea(
                      child: Column(
                        children: [
                          BlocBuilder<SelectBloc<bool>, SelectState<bool>>(
                            builder: (context, state) {
                              final isFocused = state.value ?? false;
                              return Padding(
                                padding: EdgeInsets.all(16.w),
                                child: Row(
                                  spacing: 12.w,
                                  children: [
                                    Expanded(
                                      child: Focus(
                                        onFocusChange: (focused) {
                                          context.read<SelectBloc<bool>>().add(
                                            Select(value: focused),
                                          );
                                        },
                                        child: CustomSearchField(
                                          hintText: 'Tìm câu hỏi',
                                          controller: _searchCon,
                                        ),
                                      ),
                                    ),
                                    if (isFocused)
                                      CustomAdaptiveButton(
                                        onPressed: () {
                                          _searchCon.clear();
                                          FocusScope.of(context).unfocus();
                                          context.read<SelectBloc<bool>>().add(
                                            const Select(value: false),
                                          );
                                        },
                                        text: 'Hủy',
                                        backgroundColor: BackgroundColors
                                            .backgroundButtonSecondary,
                                        textColor:
                                            TextColors.textButtonSecondary,
                                        radius: 40.r,
                                      ),
                                  ],
                                ),
                              );
                            },
                          ),
                          Expanded(
                            child: RefreshIndicator(
                              onRefresh: () async => _onRefresh(),
                              child: state.isLoading && state.items.isEmpty
                                  ? const Center(
                                      child: CircularProgressIndicator(),
                                    )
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
                                  : ListView.separated(
                                      controller: _scrollCon,
                                      padding: EdgeInsets.symmetric(
                                        vertical: 8.h,
                                        horizontal: 16.w,
                                      ),
                                      itemBuilder: (context, index) {
                                        return CustomAdaptiveTapEffect(
                                          onPressed: () {
                                            context.push(
                                              "/account/faq-detail",
                                              extra: {
                                                'id': state.items[index].id,
                                              },
                                            );
                                          },
                                          child: Padding(
                                            padding: EdgeInsets.symmetric(
                                              vertical: 16.h,
                                            ),
                                            child: Row(
                                              spacing: 12.w,
                                              children: [
                                                Expanded(
                                                  child: Text(
                                                    state.items[index].title ??
                                                        "",
                                                    style: Theme.of(context)
                                                        .textTheme
                                                        .titleMedium!
                                                        .copyWith(
                                                          fontSize: 17.sp,
                                                          fontWeight:
                                                              FontWeight.w400,
                                                          color: TextColors
                                                              .textDefaultPrimary,
                                                        ),
                                                    maxLines: 2,
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                  ),
                                                ),
                                                Icon(
                                                  Icons.chevron_right_rounded,
                                                  size: 24.w,
                                                  color: IconColors
                                                      .iconDefaultPrimary,
                                                ),
                                              ],
                                            ),
                                          ),
                                        );
                                      },
                                      separatorBuilder: (context, index) =>
                                          SizedBox(height: 12.h),
                                      itemCount: state.items.length,
                                    ),
                            ),
                          ),
                        ],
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
              );
            },
          ),
    );
  }
}
