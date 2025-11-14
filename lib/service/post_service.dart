import 'package:flutter/material.dart';
import 'package:ns_devil/core/constants/api_constants.dart';
import 'package:ns_devil/core/utils/api_helpers.dart';


class PostService {
  Future<dynamic> fetchPosts({required BuildContext context}) async {
    return await ApiHelpers.get(
      path: ApiConstants.postData,
      context: context,
    );
  }
}
