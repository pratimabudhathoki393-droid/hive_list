import 'package:ns_devil/models/pagination_model.dart';



abstract class SearchState {}

class SearchInitial extends SearchState {}

class SearchLoading extends SearchState {}

class SearchLoaded extends SearchState {
  final PaginationModel paginationModel;
  final bool hasMore;
  final bool isLoadMore;

  SearchLoaded({
    required this.paginationModel,
    required this.hasMore,
    this.isLoadMore = false,
  });
}

class SearchError extends SearchState {
  final String message;
  SearchError(this.message);
}
