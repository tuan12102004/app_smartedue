part of 'noti_bloc.dart';

@freezed
sealed class NotiEvent with _$NotiEvent {
  const factory NotiEvent.countUnread() = CountUnread;
  const factory NotiEvent.saveNotiList(List<NotiEntity> notiList) = SaveNotiList;
  const factory NotiEvent.readAllNoti() = ReadAllNoti;
  const factory NotiEvent.getDetailNoti({required int id}) = GetDetailNoti;
  const factory NotiEvent.readNoti({required int id}) = ReadNoti;
  const factory NotiEvent.deleteNoti({required int id}) = DeleteNoti;
}