part of 'noti_bloc.dart';

@freezed
sealed class NotiState with _$NotiState {
  const factory NotiState({
    @Default(false) bool isLoading,
    List<NotiEntity>? notiList,
    int? countUnread,
    @Default(false) bool resultReadAll,
    NotiEntity? detailNoti,
    @Default(false) bool resultDelete,
    Failure? failure,
  }) = _NotiState;
}