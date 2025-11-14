import 'package:flutter/material.dart';
import 'package:ns_devil/models/pagination_model.dart';
import 'package:ns_devil/service/search_service.dart';



class SearchRepository {
  final SearchService service;

  SearchRepository({required this.service});

  Future<PaginationModel> searchPosts(
    BuildContext context, {
    required String query,
  }) async {
    final Map<String, dynamic> json =
        await service.searchPosts(context: context, query: query);
    return PaginationModel.fromJson(json);
  }

  Future<PaginationModel> getMorePosts({
    required BuildContext context,
    required int skip,
    int limit = 10,
  }) async {
    final Map<String, dynamic> json =
        await service.getMorePosts(context: context, skip: skip, limit: limit);
    return PaginationModel.fromJson(json);
  }
}
