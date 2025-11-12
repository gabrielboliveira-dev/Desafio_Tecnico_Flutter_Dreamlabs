import '../../domain/entities/post_entity.dart';
import '../../domain/repositories/post_repository.dart';
import '../datasources/api_datasource.dart';

class PostRepositoryImpl implements PostRepository {
  
  final ApiDataSource dataSource;

  PostRepositoryImpl({required this.dataSource});

  @override
  Future<List<PostEntity>> getPosts() async {
    try {
      final postModels = await dataSource.getPosts();

      final List<PostEntity> postEntities = postModels;
      
      return postEntities;

    } on ServerException catch (e) {
      throw Exception(e.message); 
    }
  }
}