import 'package:app_smartedu_3220/common/blocs/dialog_observer/dialog_observer_bloc.dart';
import 'package:app_smartedu_3220/common/blocs/paginator/paginator_bloc.dart';
import 'package:app_smartedu_3220/common/blocs/select/select_bloc.dart';
import 'package:app_smartedu_3220/core/di/service_locator.dart';
import 'package:app_smartedu_3220/core/usecase/usecase.dart';
import 'package:app_smartedu_3220/core/utils/util_methods.dart';
import 'package:app_smartedu_3220/features/account/presentation/blocs/profile/profile_bloc.dart';
import 'package:app_smartedu_3220/features/post/domain/entity/post_entity.dart';
import 'package:app_smartedu_3220/features/post/domain/usecase/get_posts_usecase.dart';
import 'package:app_smartedu_3220/features/home/presentation/blocs/home/home_bloc.dart';
import 'package:app_smartedu_3220/features/home/presentation/components/home_app_bar.dart';
import 'package:app_smartedu_3220/features/home/presentation/components/home_carousel_section.dart';
import 'package:app_smartedu_3220/features/home/presentation/components/home_posts_section.dart';
import 'package:app_smartedu_3220/features/home/presentation/components/home_products_section.dart';
import 'package:app_smartedu_3220/features/home/presentation/components/home_statistics_section.dart';
import 'package:app_smartedu_3220/features/notification/domain/entity/noti_entity.dart';
import 'package:app_smartedu_3220/features/notification/domain/usecase/get_all_noti_usecase.dart';
import 'package:app_smartedu_3220/features/notification/presentation/blocs/noti/noti_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:toastification/toastification.dart';

class HomeMobile extends StatefulWidget {
  const HomeMobile({super.key});

  @override
  State<HomeMobile> createState() => _HomeMobileState();
}

class _HomeMobileState extends State<HomeMobile> {
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [BlocProvider(create: (context) => sl<SelectBloc<int>>())],
      child: MultiBlocListener(
        listeners: [
          BlocListener<HomeBloc, HomeState>(
            bloc: context.read<HomeBloc>(),
            listener: _onListenerToTheEventWhenLoadData,
          ),
          BlocListener<
            PaginatorBloc<NotiEntity, NoParam>,
            PaginatorState<NotiEntity>
          >(
            bloc: context.read<PaginatorBloc<NotiEntity, NoParam>>(),
            listener: (context, state) {
              if (state.isLoaded && state.items.isNotEmpty) {
                context.read<NotiBloc>().add(
                  NotiEvent.saveNotiList(state.items),
                );
              }
            },
          ),
        ],
        child: BlocBuilder<HomeBloc, HomeState>(
          bloc: context.read<HomeBloc>(),
          builder: (context, state) {
            return Scaffold(
              body: SafeArea(
                child: RefreshIndicator(
                  onRefresh: () async {
                    context.read<HomeBloc>().add(LoadDataHome());
                    context.read<ProfileBloc>().add(GetDetailUser());
                    context.read<PaginatorBloc<PostEntity, String>>().add(
                      LoadInitial(usecase: sl<GetPostsUsecase>(), limit: 4),
                    );
                    context.read<PaginatorBloc<NotiEntity, NoParam>>().add(
                      LoadInitial(usecase: sl<GetAllNotiUsecase>(), limit: 10),
                    );
                  },
                  child: SingleChildScrollView(
                    padding: EdgeInsets.all(16.w),
                    physics: AlwaysScrollableScrollPhysics(),
                    child: Column(
                      spacing: 20.h,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        BlocBuilder<ProfileBloc, ProfileState>(
                          bloc: context.read<ProfileBloc>(),
                          builder: (context, state) {
                            if (state.profileEntity != null) {
                              return HomeAppBar(
                                userName: state.profileEntity!.fullname ?? "",
                                countUnreadNoti:
                                    context
                                        .read<NotiBloc>()
                                        .state
                                        .countUnread ??
                                    0,
                                onNotificationTap: () =>
                                    context.push('/home/notification'),
                              );
                            }
                            return HomeAppBar(
                              userName: '',
                              countUnreadNoti: 0,
                              onNotificationTap: () =>
                                  context.push('/home/notification'),
                            );
                          },
                        ),
                        if (state.sliders != null &&
                            state.sliders!.items.isNotEmpty)
                          HomeCarouselSection(
                            listImg: state.sliders != null
                                ? state.sliders!.items
                                      .map((slider) => slider.mobileImage ?? "")
                                      .toList()
                                : [],
                          ),

                        HomeStatisticsSection(),

                        HomeProductsSection(
                          onSeeMore: () => context.push('/home/product-list'),
                        ),

                        HomePostsSection(
                          onSeeMore: () => context.push('/home/post-list'),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  void _onListenerToTheEventWhenLoadData(
    BuildContext context,
    HomeState state,
  ) {
    if (state.isLoading) {
      showAppLoading(context);
    } else if (state.failure != null) {
      if (context.mounted) {
        if (sl<DialogObserverBloc>().state.dialogQuantity > 0) {
          context.pop();
        }
        showAppToast(
          context,
          des: state.failure!.err,
          type: ToastificationType.error,
        );
      }
    } else if (state.sliders != null && state.statistic != null) {
      if (context.mounted) {
        if (sl<DialogObserverBloc>().state.dialogQuantity > 0) {
          context.pop();
        }
      }
    }
  }
}
