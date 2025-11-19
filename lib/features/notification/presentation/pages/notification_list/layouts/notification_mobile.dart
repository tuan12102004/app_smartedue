import 'package:app_smartedu_3220/common/blocs/paginator/paginator_bloc.dart';
import 'package:app_smartedu_3220/common/widgets/custom_adaptive_tap_effect.dart';
import 'package:app_smartedu_3220/common/widgets/custom_appbar.dart';
import 'package:app_smartedu_3220/core/consts/app_colors.dart';
import 'package:app_smartedu_3220/core/di/service_locator.dart';
import 'package:app_smartedu_3220/core/usecase/usecase.dart';
import 'package:app_smartedu_3220/core/utils/util_methods.dart';
import 'package:app_smartedu_3220/features/notification/domain/entity/noti_entity.dart';
import 'package:app_smartedu_3220/features/notification/domain/usecase/get_all_noti_usecase.dart';
import 'package:app_smartedu_3220/features/notification/presentation/blocs/noti/noti_bloc.dart';
import 'package:app_smartedu_3220/features/notification/presentation/pages/notification_list/components/notification_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:toastification/toastification.dart';

class NotificationMobile extends StatefulWidget {
  const NotificationMobile({super.key});

  @override
  State<NotificationMobile> createState() => _NotificationMobileState();
}

class _NotificationMobileState extends State<NotificationMobile> {
  late final PaginatorBloc<NotiEntity, NoParam> _notiPagiBloc;
  late final ScrollController _scrollCon;

  final _limit = 10;

  @override
  void initState() {
    _notiPagiBloc = sl<PaginatorBloc<NotiEntity, NoParam>>()
      ..add(LoadInitial(usecase: sl<GetAllNotiUsecase>(), limit: _limit));

    _scrollCon = ScrollController()
      ..addListener(() {
        if (_scrollCon.position.pixels == _scrollCon.position.maxScrollExtent) {
          _notiPagiBloc.add(
            LoadMore<NotiEntity, NoParam>(
              usecase: sl<GetAllNotiUsecase>(),
              limit: _limit,
            ),
          );
        }
      });
    super.initState();
  }

  void _loadInitial() {
    _notiPagiBloc.add(
      LoadInitial(usecase: sl<GetAllNotiUsecase>(), limit: _limit),
    );
  }

  void _onLoadMoreWhenTheDataHasNotOccupiedTheEntireScreen() {
    if (!_scrollCon.hasClients || _scrollCon.position.maxScrollExtent > 0) {
      return;
    }
    if (_scrollCon.position.pixels == 0) {
      _notiPagiBloc.add(
        LoadMore<NotiEntity, NoParam>(
          usecase: sl<GetAllNotiUsecase>(),
          limit: _limit,
        ),
      );
    }
  }

  @override
  void dispose() {
    _notiPagiBloc.close();
    _scrollCon.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider.value(value: _notiPagiBloc),
        BlocProvider.value(value: sl<NotiBloc>()),
      ],
      child:
          BlocListener<
            PaginatorBloc<NotiEntity, NoParam>,
            PaginatorState<NotiEntity>
          >(
            listener: (context, state) {
              if (state.isLoaded && state.items.isNotEmpty) {
                context.read<NotiBloc>().add(
                  NotiEvent.saveNotiList(state.items),
                );
              }
            },
            child:
                BlocConsumer<
                  PaginatorBloc<NotiEntity, NoParam>,
                  PaginatorState<NotiEntity>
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
                        actions: [
                          Padding(
                            padding: EdgeInsets.only(right: 16.w),
                            child: CustomAdaptiveTapEffect(
                              onPressed: () {
                                context.read<NotiBloc>().add(ReadAllNoti());
                              },
                              child: Icon(
                                Icons.done_all_rounded,
                                color: IconColors.iconNavigationBarEnabled,
                                size: 22.w,
                              ),
                            ),
                          ),
                        ],
                        title: Text(
                          'Thông báo hệ thống',
                          style: Theme.of(context).textTheme.bodyLarge!
                              .copyWith(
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
                            child: RefreshIndicator(
                              onRefresh: () async => _loadInitial(),
                              child: BlocBuilder<NotiBloc, NotiState>(
                                builder: (context, notiState) {
                                  final notiList = notiState.notiList ?? [];

                                  return ListView.separated(
                                    controller: _scrollCon,
                                    padding: EdgeInsets.all(16.w),
                                    itemBuilder: (context, index) {
                                      final noti = notiList[index];
                                      return NotificationItem(
                                        id: noti.id ?? 0,
                                        title: noti.title ?? "",
                                        content: noti.message ?? "",
                                        status: noti.status == 1,
                                        onTap: () {
                                          if (noti.status == 1) {
                                            context.read<NotiBloc>().add(
                                              ReadNoti(id: noti.id!),
                                            );
                                          }
                                          context.push(
                                            '/home/notification-detail',
                                            extra: {'id': noti.id},
                                          );
                                        },
                                      );
                                    },
                                    separatorBuilder: (context, index) =>
                                        SizedBox(height: 12.h),
                                    itemCount: notiList.length,
                                  );
                                },
                              ),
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
          ),
    );
  }
}
