import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/posts_repository.dart';
import '../../logic/create/create_post_cubit.dart';
import '../../logic/create/create_post_state.dart';

class CreatePostResult {
  final int id;
  final String title;
  final String body;
  final int userId;
  CreatePostResult({
    required this.id,
    required this.title,
    required this.body,
    required this.userId,
  });
}

class CreatePostDialog extends StatefulWidget {
  final PostsRepository repository;
  const CreatePostDialog({super.key, required this.repository});
  @override
  State<CreatePostDialog> createState() => _CreatePostDialogState();
}

class _CreatePostDialogState extends State<CreatePostDialog> {
  final _formKey = GlobalKey<FormState>();
  String _title = '';
  String _body = '';
  int _userId = 1;
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => CreatePostCubit(repository: widget.repository),
      child: AlertDialog(
        title: const Text('Crear nuevo registro'),
        content: BlocConsumer<CreatePostCubit, CreatePostState>(
          listener: (context, state) {
            if (!state.isSubmitting && state.createdPost != null) {
              final createdPost = state.createdPost!;
              Navigator.of(context).pop(
                CreatePostResult(
                  id: createdPost.id,
                  title: createdPost.title,
                  body: createdPost.body,
                  userId: createdPost.userId,
                ),
              );
            }
          },
          builder: (context, state) {
            return SizedBox(
              width: 400,
              child: Form(
                key: _formKey,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextFormField(
                      decoration: const InputDecoration(
                        labelText: 'Title',
                        border: OutlineInputBorder(),
                      ),
                      onSaved: (value) => _title = value?.trim() ?? '',
                      validator: (value) =>
                          (value == null || value.trim().isEmpty)
                              ? 'Requerido'
                              : null,
                    ),
                    const SizedBox(height: 12),
                    TextFormField(
                      decoration: const InputDecoration(
                        labelText: 'Body',
                        border: OutlineInputBorder(),
                      ),
                      maxLines: 3,
                      onSaved: (v) => _body = v?.trim() ?? '',
                      validator: (v) =>
                          (v == null || v.trim().isEmpty) ? 'Requerido' : null,
                    ),
                    const SizedBox(height: 12),
                    DropdownButtonFormField<int>(
                      value: _userId,
                      decoration: const InputDecoration(
                        labelText: 'User ID',
                        border: OutlineInputBorder(),
                      ),
                      items: [1, 2, 3, 4, 5]
                          .map((id) => DropdownMenuItem(
                                value: id,
                                child: Text(id.toString()),
                              ))
                          .toList(),
                      onChanged: (selectedId) {
                        if (selectedId != null) _userId = selectedId;
                      },
                    ),
                    if (state.error != null) ...[
                      const SizedBox(height: 8),
                      Text(
                        state.error!,
                        style: const TextStyle(color: Colors.red),
                      ),
                    ],
                  ],
                ),
              ),
            );
          },
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancelar'),
          ),
          BlocBuilder<CreatePostCubit, CreatePostState>(
            builder: (context, state) {
              return FilledButton(
                onPressed: state.isSubmitting
                    ? null
                    : () {
                        if (_formKey.currentState!.validate()) {
                          _formKey.currentState!.save();
                          context.read<CreatePostCubit>().submit(
                                title: _title,
                                body: _body,
                                userId: _userId,
                              );
                        }
                      },
                child: state.isSubmitting
                    ? const SizedBox(
                        height: 18,
                        width: 18,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Text('Crear'),
              );
            },
          ),
        ],
      ),
    );
  }
}
