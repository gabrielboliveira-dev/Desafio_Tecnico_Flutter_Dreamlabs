import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:provider/provider.dart';

import 'data/datasources/api_datasource.dart';
import 'data/repositories/post_repository_impl.dart';
import 'domain/repositories/post_repository.dart';
import 'presentation/pages/post_list_page.dart';
import 'presentation/providers/post_provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        Provider<http.Client>(create: (_) => http.Client()),

        Provider<ApiDataSource>(
          create: (context) =>
              ApiDataSourceImpl(client: context.read<http.Client>()),
        ),

        Provider<PostRepository>(
          create: (context) =>
              PostRepositoryImpl(dataSource: context.read<ApiDataSource>()),
        ),

        ChangeNotifierProvider<PostProvider>(
          create: (context) =>
              PostProvider(postRepository: context.read<PostRepository>()),
        ),
      ],

      child: MaterialApp(
        title: 'Posts App',
        theme: ThemeData(primarySwatch: Colors.deepPurple, useMaterial3: true),
        home: PostListPage(),
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}
