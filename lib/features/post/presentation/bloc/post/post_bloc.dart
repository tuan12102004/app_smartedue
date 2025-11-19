import 'package:app_smartedu_3220/core/errors/failure.dart';
import 'package:app_smartedu_3220/features/post/domain/entity/post_entity.dart';
import 'package:app_smartedu_3220/features/post/domain/usecase/get_detail_post_usecase.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

part 'post_state.dart';
part 'post_event.dart';
part 'post_bloc.freezed.dart';

@injectable
class PostBloc extends Bloc<PostEvent, PostState> {
  final GetDetailPostUsecase getDetailPostUsecase;

  PostBloc({required this.getDetailPostUsecase}) : super(const _PostState()) {
    on<GetDetailPost>(_onGetDetailPost);
  }

  void _onGetDetailPost(GetDetailPost event, Emitter<PostState> emit) async {
    emit(state.copyWith(isLoading: true));

    final res = await getDetailPostUsecase(event.id);

    res.fold(
      (failure) => emit(state.copyWith(isLoading: false, failure: failure)),
      (result) => emit(state.copyWith(isLoading: false, detailPost: result)),
    );
  }
}
