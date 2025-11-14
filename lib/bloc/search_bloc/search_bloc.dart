// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:ns_devil/repository/search_repository.dart';
// import 'search_event.dart';
// import 'search_state.dart';

// import 'package:ns_devil/models/pagination_model.dart';

// class SearchBloc extends Bloc<SearchEvent, SearchState> {
//   final SearchRepository repository;

//   SearchBloc({required this.repository}) : super(SearchInitial()) {
//     on<FetchSearchEvent>(_onFetchSearch);
//   }

//   Future<void> _onFetchSearch(
//       FetchSearchEvent event, Emitter<SearchState> emit) async {
//     final currentState = state;

//     try {
//       if (event.isLoadMore && currentState is SearchLoaded) {
//         // Load more
//         final newData = await repository.getMorePosts(
//           context: event.context,
//           skip: event.skip,
//           limit: event.limit,
//         );

//         final List<Post> updatedPosts = [
//           ...currentState.paginationModel.posts ?? [],
//           ...newData.posts ?? [],
//         ];

//         final bool hasMore = updatedPosts.length < (newData.total ?? 0);

//         emit(SearchLoaded(
//           paginationModel: PaginationModel(
//             posts: updatedPosts,
//             total: newData.total,
//             skip: newData.skip,
//             limit: newData.limit,
//           ),
//           hasMore: hasMore,
//           isLoadMore: true,
//         ));
//       } else {
//         // First load
//         emit(SearchLoading());

//         final data = await repository.searchPosts(
//           event.context,
//           query: event.query,
//         );

//         final bool hasMore = (data.posts?.length ?? 0) < (data.total ?? 0);

//         emit(SearchLoaded(
//           paginationModel: data,
//           hasMore: hasMore,
//         ));
//       }
//     } catch (e) {
//       emit(SearchError(e.toString()));
//     }
//   }
// }
