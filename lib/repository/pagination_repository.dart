import 'package:ns_devil/service/pagination_service.dart';

import '../models/pagination_model.dart';

class PaginationRepository {
  final PaginationService service;

  PaginationRepository(this.service);

  Future<List<PaginationModel>> getPosts() {
    return service.fetchPosts();
  }
}
