import 'package:ns_devil/bloc/post_data_bloc/post_event.dart';
import 'package:ns_devil/bloc/post_data_bloc/post_state.dart';
import 'package:ns_devil/repository/post_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PostBloc extends Bloc<PostEvent, PostState> {
  final PostRepository repository;

  PostBloc({required this.repository}) : super(PostInitial()) {
    on<FetchPostsEvent>(_onFetchPosts);
  }

  Future<void> _onFetchPosts(
    FetchPostsEvent event,
    Emitter<PostState> emit,
  ) async {
    emit(PostLoading());
    try {
      final postModel = await repository.getPosts(event.context);
      emit(PostLoaded(postModel));
    } catch (e) {
      emit(PostError(e.toString()));
    }
  }
}
