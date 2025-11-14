import 'package:flutter/material.dart';
import 'package:ns_devil/core/constants/api_constants.dart';
import 'package:ns_devil/core/utils/api_helpers.dart';


// class SearchService {
//   Future<Map<String, dynamic>> searchPosts({
//     required BuildContext context,
//     required String query,
//   }) async {
//     final response = await ApiHelpers.get(
//       path: ApiConstants.searchData,
//       context: context,
//       queryParms: {"q": query},
//     );
//     return response;
//   }

//   Future<Map<String, dynamic>> getMorePosts({
//     required BuildContext context,
//     required int skip,
//     int limit = 10,
//   }) async {
//     final response = await ApiHelpers.get(
//       path: ApiConstants.pagination, // /posts endpoint
//       context: context,
//       queryParms: {"skip": skip, "limit": limit},
//     );
//     return response;
//   }
// }


class SearchService {
  Future<Map<String, dynamic>> searchPosts({
    required BuildContext context,
    required String query,
  }) async {
    final response = await ApiHelpers.get(
      path: ApiConstants.searchData,
      context: context,
      queryParms: {"q": query},
    );
    return response;
  }

  Future<Map<String, dynamic>> getMorePosts({
    required BuildContext context,
    required int skip,
    int limit = 10,
  }) async {
    final response = await ApiHelpers.get(
      path: ApiConstants.pagination, // /posts endpoint
      context: context,
      queryParms: {"skip": skip, "limit": limit},
    );
    return response;
  }
}
