

import 'package:ns_devil/models/pagination_model.dart';

abstract class PaginationState {}

class PaginationInitial extends PaginationState {}

class PaginationLoading extends PaginationState {}

class PaginationLoaded extends PaginationState {
  final List<PaginationModel> posts;

  PaginationLoaded(this.posts);
}

class PaginationError extends PaginationState {
  final String message;

  PaginationError(this.message);
}
