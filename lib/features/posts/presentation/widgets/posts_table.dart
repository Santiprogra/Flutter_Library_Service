import 'package:flutter/material.dart';
import '../../data/models/post_model.dart';
import '../pages/post_detail_page.dart';

class PostsTable extends StatelessWidget {
  final List<PostModel> posts;
  final VoidCallback? onPreviousPage;
  final VoidCallback? onNextPage;
  final int currentPage;
  final int totalPages;

  const PostsTable({
    super.key,
    required this.posts,
    required this.onPreviousPage,
    required this.onNextPage,
    required this.currentPage,
    required this.totalPages,
  });

  String _truncateBody(String body) {
    if (body.length <= 10) return body;
    return body.substring(0, 10);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: Card(
            elevation: 2,
            child: LayoutBuilder(
              builder: (context, constraints) {
                return SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: ConstrainedBox(
                    constraints:
                        BoxConstraints(minWidth: constraints.maxWidth),
                    child: SingleChildScrollView(
                      scrollDirection: Axis.vertical,
                      child: DataTable(
                        columns: const [
                          DataColumn(label: Text('ID')),
                          DataColumn(label: Text('Title')),
                          DataColumn(label: Text('Body (10 chars)')),
                        ],
                        rows: posts.map((post) {
                          return DataRow(
                            cells: [
                              DataCell(
                                Text(post.id.toString()),
                                onTap: () => _goToDetail(context, post),
                              ),
                              DataCell(
                                Text(post.title),
                                onTap: () => _goToDetail(context, post),
                              ),
                              DataCell(
                                InkWell(
                                  onTap: () {
                                    showDialog(
                                      context: context,
                                      builder: (_) => AlertDialog(
                                        title:
                                            const Text('Contenido completo'),
                                        content: Text(post.body),
                                        actions: [
                                          TextButton(
                                            onPressed: () =>
                                                Navigator.of(context).pop(),
                                            child: const Text('Cerrar'),
                                          ),
                                        ],
                                      ),
                                    );
                                  },
                                  child: Tooltip(
                                    message: 'Ver body completo',
                                    child: Text(_truncateBody(post.body)),
                                  ),
                                ),
                              ),
                            ],
                          );
                        }).toList(),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ),

        const SizedBox(height: 8),

        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            IconButton(
              onPressed: onPreviousPage,
              icon: const Icon(Icons.chevron_left),
            ),
            Text('Página $currentPage de $totalPages'),
            IconButton(
              onPressed: onNextPage,
              icon: const Icon(Icons.chevron_right),
            ),
          ],
        ),
      ],
    );
  }

  void _goToDetail(BuildContext context, PostModel post) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => PostDetailPage(post: post),
      ),
    );
  }
}
