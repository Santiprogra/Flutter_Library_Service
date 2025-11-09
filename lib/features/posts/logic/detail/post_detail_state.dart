import 'package:equatable/equatable.dart';
import '../../data/models/post_model.dart';

class PostDetailState extends Equatable {
  final bool isLoading;
  final PostModel? post;
  final String? error;
  const PostDetailState({
    required this.isLoading,
    this.post,
    this.error,
  });
  factory PostDetailState.initial() => const PostDetailState(isLoading: false);
  PostDetailState copyWith({
    bool? isLoading,
    PostModel? post,
    String? error,
  }) {
    return PostDetailState(
      isLoading: isLoading ?? this.isLoading,
      post: post ?? this.post,
      error: error,
    );
  }

  @override
  List<Object?> get props => [isLoading, post ?? '', error ?? ''];
}
