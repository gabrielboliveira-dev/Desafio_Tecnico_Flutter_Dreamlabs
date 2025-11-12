import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/post_models.dart';

class ServerException implements Exception {
  final String message;
  ServerException(this.message);
}

abstract class ApiDataSource {
  Future<List<PostModel>> getPosts();
}

class ApiDataSourceImpl implements ApiDataSource {
  final http.Client client;
  final String _baseUrl = "https://jsonplaceholder.typicode.com";

  ApiDataSourceImpl({required this.client});

  @override
  Future<List<PostModel>> getPosts() async {
    final response = await client.get(
      Uri.parse('$_baseUrl/posts'),
      headers: {'Content-Type': 'application/json'},
    );

    if (response.statusCode == 200) {
      final List jsonList = json.decode(response.body);

      return jsonList.map((json) => PostModel.fromJson(json)).toList();
    } else {
      throw ServerException(
        'Falha ao buscar posts. Código: ${response.statusCode}',
      );
    }
  }
}
