import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/posts_repository.dart';
import '../../data/models/post_model.dart';
import 'posts_list_state.dart';

class PostsListCubit extends Cubit<PostsListState> {
  final PostsRepository repository;
  PostsListCubit({required this.repository}) : super(PostsListState.initial());
  Future<void> loadPosts() async {
    emit(state.copyWith(isLoading: true, error: null));
    try {
      final posts = await repository.fetchPosts();
      emit(state.copyWith(
        allPosts: posts,
        isLoading: false,
        currentPageIndex: 0,
      ));
    } catch (e) {
      emit(state.copyWith(
        isLoading: false,
        error: e.toString(),
      ));
    }
  }

  void changePageSize(PageSize size) {
    emit(state.copyWith(
      pageSize: size,
      currentPageIndex: 0,
    ));
  }

  void goToPage(int pageIndex) {
    final newIndex = pageIndex.clamp(0, state.totalPages - 1);
    emit(state.copyWith(currentPageIndex: newIndex));
  }

  void updateFilter(String filter) {
    emit(state.copyWith(filter: filter));
  }

  void addCreatedPost({
  required String title,
  required String body,
  required int userId,
}) {
  final newId = (state.allPosts.isNotEmpty)
      ? state.allPosts.map((p) => p.id).reduce((a, b) => a > b ? a : b) + 1
      : 101;

  final newPost = PostModel(
    id: newId,
    title: title,
    body: body,
    userId: userId,
  );

  final updatedPosts = List<PostModel>.from(state.allPosts)..insert(0, newPost);
  emit(state.copyWith(allPosts: updatedPosts));
}

}
