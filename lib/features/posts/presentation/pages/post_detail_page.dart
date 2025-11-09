import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/api_client.dart';
import '../../data/posts_repository.dart';
import '../../data/models/post_model.dart';
import '../../logic/detail/post_detail_cubit.dart';
import '../../logic/detail/post_detail_state.dart';

class PostDetailPage extends StatelessWidget {
  final PostModel post;
  const PostDetailPage({super.key, required this.post});

  @override
  Widget build(BuildContext context) {
    final repository = PostsRepository(apiClient: ApiClient());

    return BlocProvider(
      create: (_) =>
          PostDetailCubit(repository: repository)..loadLocalOrRemote(post),
      child: Scaffold(
        appBar: AppBar(
          title: Text('Detalle libro ${post.id}'),
        ),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: BlocBuilder<PostDetailCubit, PostDetailState>(
            builder: (context, state) {
              if (state.isLoading) {
                return const Center(child: CircularProgressIndicator());
              }

              if (state.error != null) {
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.warning_amber_rounded,
                        size: 64,
                        color: Colors.orange,
                      ),
                      const SizedBox(height: 16),
                      Text(
                        state.error!,
                        style: const TextStyle(
                          fontSize: 16,
                          color: Colors.black87,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                );
              }

              if (state.post == null) {
                return const Center(child: Text('Sin información'));
              }

              final p = state.post!;
              final isLandscape =
                  MediaQuery.of(context).orientation == Orientation.landscape;

              return SingleChildScrollView(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: Align(
                  alignment:
                      Alignment.topCenter,
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      maxWidth: isLandscape ? 700 : double.infinity,
                    ),
                    child: Card(
                      elevation: 3,
                      margin: const EdgeInsets.all(8),
                      child: Padding(
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'ID: ${p.id}',
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                            const SizedBox(height: 8),
                            Text('Usuario: ${p.userId}'),
                            const SizedBox(height: 16),
                            Text(
                              p.title,
                              style: Theme.of(context)
                                  .textTheme
                                  .titleLarge
                                  ?.copyWith(fontWeight: FontWeight.bold),
                            ),
                            const SizedBox(height: 12),
                            Text(
                              p.body,
                              style: const TextStyle(fontSize: 16, height: 1.4),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
