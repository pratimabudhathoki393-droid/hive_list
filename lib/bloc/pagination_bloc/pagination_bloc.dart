import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ns_devil/repository/pagination_repository.dart';

import 'pagination_event.dart';
import 'pagination_state.dart';

class PaginationBloc extends Bloc<PaginationEvent, PaginationState> {
  final PaginationRepository repository;

  PaginationBloc({required this.repository}) : super(PaginationInitial()) {
    on<FetchPostsEvent>(_onFetchPosts);
  }

  Future<void> _onFetchPosts(
      FetchPostsEvent event, Emitter<PaginationState> emit) async {
    try {
      emit(PaginationLoading());
      final posts = await repository.getPosts();
      emit(PaginationLoaded(posts));
    } catch (e) {
      emit(PaginationError(e.toString()));
    }
  }
}
