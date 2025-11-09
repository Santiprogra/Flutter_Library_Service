import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/posts_repository.dart';
import '../../logic/list/posts_list_cubit.dart';
import '../../logic/list/posts_list_state.dart';
import '../widgets/posts_table.dart';
import '../widgets/create_post_dialog.dart';

class PostsPage extends StatelessWidget {
  final PostsRepository repository;
  const PostsPage({super.key, required this.repository});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Biblioteca - Consulta de libros'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: BlocBuilder<PostsListCubit, PostsListState>(
          builder: (context, state) {
            if (state.isLoading) {
              return const Center(child: CircularProgressIndicator());
            }
            if (state.error != null) {
              return Center(child: Text('Error: ${state.error}'));
            }

            final cubit = context.read<PostsListCubit>();

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                
                TextField(
                  decoration: const InputDecoration(
                    labelText: 'Filtrar por título (página actual)',
                    prefixIcon: Icon(Icons.search),
                    border: OutlineInputBorder(),
                  ),
                  onChanged: cubit.updateFilter,
                ),
                const SizedBox(height: 12),

                Row(
                  children: [
                    DropdownButton<PageSize>(
                      value: state.pageSize,
                      onChanged: (size) {
                        if (size != null) cubit.changePageSize(size);
                      },
                      items: const [
                        DropdownMenuItem(
                          value: PageSize.ten,
                          child: Text('10 por página'),
                        ),
                        DropdownMenuItem(
                          value: PageSize.twenty,
                          child: Text('20 por página'),
                        ),
                        DropdownMenuItem(
                          value: PageSize.fifty,
                          child: Text('50 por página'),
                        ),
                      ],
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Align(
                        alignment: Alignment.centerRight,
                        child: FilledButton.icon(
                          onPressed: () async {
                            final created = await showDialog<CreatePostResult>(
                              context: context,
                              builder: (_) =>
                                  CreatePostDialog(repository: repository),
                            );
                            if (created != null) {
                              cubit.addCreatedPost(
                                title: created.title,
                                body: created.body,
                                userId: created.userId,
                              );
                            }
                          },
                          icon: const Icon(Icons.add),
                          label: const Text('Nuevo registro'),
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 16),

                Expanded(
                  child: PostsTable(
                    posts: state.currentPageItems,
                    onPreviousPage: state.currentPageIndex > 0
                        ? () => cubit.goToPage(state.currentPageIndex - 1)
                        : null,
                    onNextPage: state.currentPageIndex < state.totalPages - 1
                        ? () => cubit.goToPage(state.currentPageIndex + 1)
                        : null,
                    currentPage: state.currentPageIndex + 1,
                    totalPages: state.totalPages,
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
