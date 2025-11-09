import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/posts_repository.dart';
import '../../data/models/post_model.dart';
import 'post_detail_state.dart';

class PostDetailCubit extends Cubit<PostDetailState> {
  final PostsRepository repository;

  PostDetailCubit({required this.repository}) : super(PostDetailState.initial());

  Future<void> loadDetail(int id) async {
    emit(state.copyWith(isLoading: true, error: null));
    try {
      final post = await repository.fetchPostDetail(id);
      emit(state.copyWith(isLoading: false, post: post));
    } catch (e) {
      emit(state.copyWith(isLoading: false, error: e.toString()));
    }
  }

  Future<void> loadLocalOrRemote(PostModel post) async {
    emit(state.copyWith(isLoading: true, error: null));

    if (post.id > 100) {
      emit(state.copyWith(isLoading: false, post: post));
      return;
    }

    try {
      final remote = await repository.fetchPostDetail(post.id);
      emit(state.copyWith(isLoading: false, post: remote));
    } catch (e) {
      final msg = e.toString();
      emit(state.copyWith(isLoading: false, error: msg));
    }
  }
}
