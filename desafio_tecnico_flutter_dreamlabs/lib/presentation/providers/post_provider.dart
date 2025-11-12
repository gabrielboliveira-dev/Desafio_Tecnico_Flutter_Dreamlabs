import 'package:flutter/material.dart';
import '../../domain/entities/post_entity.dart';
import '../../domain/repositories/post_repository.dart';

enum ViewState { initial, loading, success, error }

class PostProvider extends ChangeNotifier {
  
  final PostRepository postRepository;

  PostProvider({required this.postRepository});

  ViewState _state = ViewState.initial;
  String _errorMessage = '';
  List<PostEntity> _posts = [];

  ViewState get state => _state;
  String get errorMessage => _errorMessage;
  List<PostEntity> get posts => _posts;

  Future<void> fetchPosts() async {

    _state = ViewState.loading;
    notifyListeners();

    try {
      _posts = await postRepository.getPosts();
      
      _state = ViewState.success;
      
    } catch (e) {
      _state = ViewState.error;
      _errorMessage = 'Erro ao buscar posts: ${e.toString()}';
    }
    notifyListeners();
  }
}