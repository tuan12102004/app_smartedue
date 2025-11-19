import 'package:app_smartedu_3220/core/errors/failure.dart';
import 'package:app_smartedu_3220/core/usecase/usecase.dart';
import 'package:app_smartedu_3220/features/notification/domain/entity/noti_entity.dart';
import 'package:app_smartedu_3220/features/notification/domain/usecase/delete_noti_usecase.dart';
import 'package:app_smartedu_3220/features/notification/domain/usecase/get_detail_noti_usecase.dart';
import 'package:app_smartedu_3220/features/notification/domain/usecase/read_all_noti_usecase.dart';
import 'package:app_smartedu_3220/features/notification/domain/usecase/read_noti_usecase.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

part 'noti_state.dart';
part 'noti_event.dart';
part 'noti_bloc.freezed.dart';

@lazySingleton
class NotiBloc extends Bloc<NotiEvent, NotiState> {
  final ReadAllNotiUsecase readAllNotiUsecase;
  final GetDetailNotiUsecase getDetailNotiUsecase;
  final ReadNotiUsecase readNotiUsecase;
  final DeleteNotiUsecase deleteNotiUsecase;

  NotiBloc({
    required this.readAllNotiUsecase,
    required this.getDetailNotiUsecase,
    required this.readNotiUsecase,
    required this.deleteNotiUsecase,
  }) : super(const _NotiState()) {
    on<SaveNotiList>(_onSaveNotiList);
    on<CountUnread>(_onCountUnread);
    on<ReadAllNoti>(_onReadAllNoti);
    on<GetDetailNoti>(_onGetDetailNoti);
    on<ReadNoti>(_onReadNoti);
    on<DeleteNoti>(_onDeleteNoti);
  }

  // void _onSaveNotiList(SaveNotiList event, Emitter<NotiState> emit) {
  //   emit(
  //     state.copyWith(notiList: event.notiList, isLoading: false, failure: null),
  //   );

  //   add(const NotiEvent.countUnread());
  // }
  void _onSaveNotiList(SaveNotiList event, Emitter<NotiState> emit) {
    final currentList = state.notiList ?? [];
    final newNotis = event.notiList;

    final filteredNewNotis = newNotis
        .where((newNoti) => !currentList.any((old) => old.id == newNoti.id))
        .toList();

    final mergedList = [...currentList, ...filteredNewNotis];

    mergedList.sort((a, b) {
      final dateA = DateTime.parse(a.createdAt!);
      final dateB = DateTime.parse(b.createdAt!);
      return dateB.compareTo(dateA);
    });

    emit(state.copyWith(notiList: mergedList, isLoading: false, failure: null));

    add(const NotiEvent.countUnread());
  }

  void _onCountUnread(CountUnread event, Emitter<NotiState> emit) {
    final unreadCount =
        state.notiList?.where((noti) => noti.status == 1).length ?? 0;

    emit(state.copyWith(countUnread: unreadCount));
  }

  void _onReadAllNoti(ReadAllNoti event, Emitter<NotiState> emit) async {
    final res = await readAllNotiUsecase(NoParam());

    res.fold((failure) => emit(state.copyWith(failure: failure)), (result) {
      _updateNotiStatus(emit: emit, notiId: null, markAllAsRead: true);
      emit(state.copyWith(resultReadAll: result));
    });
  }

  void _updateNotiStatus({
    required Emitter<NotiState> emit,
    required int? notiId,
    required bool markAllAsRead,
  }) {
    final updatedList = state.notiList?.map((noti) {
      if (markAllAsRead || noti.id == notiId) {
        return noti.copyWith(status: 0);
      }
      return noti;
    }).toList();

    // emit(state.copyWith(notiList: updatedList));
    // add(const NotiEvent.countUnread());
    final unreadCount =
        updatedList?.where((noti) => noti.status == 1).length ?? 0;

    emit(state.copyWith(notiList: updatedList, countUnread: unreadCount));
  }

  void _onGetDetailNoti(GetDetailNoti event, Emitter<NotiState> emit) async {
    emit(state.copyWith(isLoading: true));

    final res = await getDetailNotiUsecase(event.id);

    res.fold(
      (failure) => emit(state.copyWith(isLoading: false, failure: failure)),
      (result) => emit(state.copyWith(isLoading: false, detailNoti: result)),
    );
  }

  void _onReadNoti(ReadNoti event, Emitter<NotiState> emit) async {
    final res = await readNotiUsecase(event.id);

    res.fold((failure) => emit(state.copyWith(failure: failure)), (success) {
      if (success) {
        _updateNotiStatus(emit: emit, notiId: event.id, markAllAsRead: false);
      }
    });
  }

  void _onDeleteNoti(DeleteNoti event, Emitter<NotiState> emit) async {
    emit(state.copyWith(isLoading: true));

    final res = await deleteNotiUsecase(event.id);

    res.fold((failure) => emit(state.copyWith(failure: failure)), (success) {
      if (success) {
        final updatedList = state.notiList
            ?.where((noti) => noti.id != event.id)
            .toList();

        final unreadCount =
            updatedList?.where((noti) => noti.status == 1).length ?? 0;

        emit(
          state.copyWith(
            notiList: updatedList,
            countUnread: unreadCount,
            isLoading: false,
          ),
        );
      }
    });
  }
}
