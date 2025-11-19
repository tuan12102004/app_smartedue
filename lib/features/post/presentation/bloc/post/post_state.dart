part of 'post_bloc.dart';

@freezed
sealed class PostState with _$PostState {
  const factory PostState({
    @Default(false) bool isLoading,
    PostEntity? detailPost,
    Failure? failure,
  }) = _PostState;
}