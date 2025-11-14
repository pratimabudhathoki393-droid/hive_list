import 'package:flutter/material.dart';
import 'package:ns_devil/service/post_service.dart';
import '../models/post_model.dart';


class PostRepository {
  final PostService service;

  PostRepository({required this.service});

  Future<PostModel> getPosts(BuildContext context) async {
    final response = await service.fetchPosts(context: context);
    return PostModel.fromJson(response);
  }
}
