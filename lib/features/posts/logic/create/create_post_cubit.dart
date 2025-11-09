import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/posts_repository.dart';
import 'create_post_state.dart';

class CreatePostCubit extends Cubit<CreatePostState> {
  final PostsRepository repository;
  CreatePostCubit({required this.repository})
      : super(CreatePostState.initial());
  Future<void> submit({
    required String title,
    required String body,
    required int userId,
  }) async {
    emit(state.copyWith(isSubmitting: true, error: null));
    try {
      final post = await repository.createPost(
        title: title,
        body: body,
        userId: userId,
      );
      emit(state.copyWith(isSubmitting: false, createdPost: post));
    } catch (e) {
      emit(state.copyWith(isSubmitting: false, error: e.toString()));
    }
  }
}
