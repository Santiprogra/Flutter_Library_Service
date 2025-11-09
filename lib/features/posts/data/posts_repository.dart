import '../../../core/api_client.dart';
import 'models/post_model.dart';

class PostsRepository {
  final ApiClient apiClient;
  PostsRepository({required this.apiClient});
  Future<List<PostModel>> fetchPosts() async {
    final list = await apiClient.getList('/posts');
    return list
        .map((e) => PostModel.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  Future<PostModel> fetchPostDetail(int id) async {
    final json = await apiClient.get('/posts/$id');
    return PostModel.fromJson(json);
  }

  Future<PostModel> createPost({
    required String title,
    required String body,
    required int userId,
  }) async {
    final json = await apiClient.post('/posts', {
      'title': title,
      'body': body,
      'userId': userId,
    });
    return PostModel.fromJson(json);
  }
}
