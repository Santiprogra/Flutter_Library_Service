import 'package:equatable/equatable.dart';
import '../../data/models/post_model.dart';

class CreatePostState extends Equatable {
  final bool isSubmitting;
  final PostModel? createdPost;
  final String? error;
  const CreatePostState({
    required this.isSubmitting,
    this.createdPost,
    this.error,
  });
  factory CreatePostState.initial() =>
      const CreatePostState(isSubmitting: false);
  CreatePostState copyWith({
    bool? isSubmitting,
    PostModel? createdPost,
    String? error,
  }) {
    return CreatePostState(
      isSubmitting: isSubmitting ?? this.isSubmitting,
      createdPost: createdPost ?? this.createdPost,
      error: error,
    );
  }

  @override
  List<Object?> get props => [isSubmitting, createdPost ?? '', error ?? ''];
}
