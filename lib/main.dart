import 'package:flutter/material.dart';
import 'package:flutter/services.dart'; 
import 'package:flutter_bloc/flutter_bloc.dart';
import 'core/api_client.dart';
import 'features/posts/data/posts_repository.dart';
import 'features/posts/logic/list/posts_list_cubit.dart';
import 'features/posts/presentation/pages/posts_page.dart';

void main() async{
   WidgetsFlutterBinding.ensureInitialized(); 

  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.landscapeLeft,
    DeviceOrientation.landscapeRight,
  ]);

  final apiClient = ApiClient();
  final repository = PostsRepository(apiClient: apiClient);
  runApp(MyApp(repository: repository));
}

class MyApp extends StatelessWidget {
  final PostsRepository repository;
  const MyApp({super.key, required this.repository});
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => PostsListCubit(repository: repository)..loadPosts(),
      child: MaterialApp(
        title: 'Biblioteca ORUS',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
          useMaterial3: true,
        ),
        home: PostsPage(repository: repository),
      ),
    );
  }
}
