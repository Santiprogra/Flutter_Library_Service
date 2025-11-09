import 'package:equatable/equatable.dart';
import '../../data/models/post_model.dart';

enum PageSize { ten, twenty, fifty }

class PostsListState extends Equatable {
  final List<PostModel> allPosts;
  final bool isLoading;
  final String? error;
  final PageSize pageSize;
  final int currentPageIndex;
  final String filter;
  const PostsListState({
    required this.allPosts,
    required this.isLoading,
    this.error,
    required this.pageSize,
    required this.currentPageIndex,
    required this.filter,
  });
  factory PostsListState.initial() => const PostsListState(
        allPosts: [],
        isLoading: false,
        pageSize: PageSize.ten,
        currentPageIndex: 0,
        filter: '',
      );
  int get pageSizeValue {
    switch (pageSize) {
      case PageSize.ten:
        return 10;
      case PageSize.twenty:
        return 20;
      case PageSize.fifty:
        return 50;
    }
  }

  int get totalPages {
    if (allPosts.isEmpty) return 1;
    return (allPosts.length / pageSizeValue).ceil();
  }

  List<PostModel> get currentPageItems {
    final start = currentPageIndex * pageSizeValue;
    final end = (start + pageSizeValue).clamp(0, allPosts.length);
    if (start >= allPosts.length) return [];
    final slice = allPosts.sublist(start, end);
    if (filter.isEmpty) return slice;
    final lower = filter.toLowerCase();
    return slice.where((p) => p.title.toLowerCase().contains(lower)).toList();
  }

  PostsListState copyWith({
    List<PostModel>? allPosts,
    bool? isLoading,
    String? error,
    PageSize? pageSize,
    int? currentPageIndex,
    String? filter,
  }) {
    return PostsListState(
      allPosts: allPosts ?? this.allPosts,
      isLoading: isLoading ?? this.isLoading,
      error: error,
      pageSize: pageSize ?? this.pageSize,
      currentPageIndex: currentPageIndex ?? this.currentPageIndex,
      filter: filter ?? this.filter,
    );
  }

  @override
  List<Object?> get props =>
      [allPosts, isLoading, error, pageSize, currentPageIndex, filter];
}
