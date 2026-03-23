import 'package:flutter/material.dart';
import 'package:smart_diary/models/post.dart';
import 'package:smart_diary/services/db_service.dart';

class PostProvider extends ChangeNotifier {
  List<Post> _posts = [];

  List<Post> get posts => _posts;

  PostProvider() {
    fetchPosts();
  }

  Future<void> fetchPosts() async {
    _posts = await DBService.getPosts();
    notifyListeners();
  }

  Future<void> addPost(Post post) async {
    await DBService.insertPost(post);
    fetchPosts();
  }

  Future<void> updatePost(Post post) async {
    await DBService.updatePost(post);
    fetchPosts();
  }

  Future<void> deletePost(int id) async {
    await DBService.deletePost(id);
    fetchPosts();
  }

  Future<void> deleteMultiple(List<int> ids) async {
    for (var id in ids) {
      await DBService.deletePost(id);
    }
    fetchPosts();
  }

  List<Post> searchPosts(String query) {
    return _posts
        .where(
          (post) => post.content.toLowerCase().contains(query.toLowerCase()),
        )
        .toList();
  }
}
