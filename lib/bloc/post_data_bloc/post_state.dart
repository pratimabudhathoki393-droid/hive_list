

import 'package:ns_devil/models/post_model.dart';

abstract class PostState {}

class PostInitial extends PostState {}

class PostLoading extends PostState {}

class PostLoaded extends PostState {
  final PostModel postModel;
  PostLoaded(this.postModel);
}

class PostError extends PostState {
  final String message;
  PostError(this.message);
}
