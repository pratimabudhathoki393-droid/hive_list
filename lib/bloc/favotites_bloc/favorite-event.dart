// favorite_event.dart
// ignore_for_file: file_names

import 'package:equatable/equatable.dart';
import 'package:ns_devil/hive/post_hive.dart';

abstract class FavoritesEvent extends Equatable {
  const FavoritesEvent();

  @override
  List<Object?> get props => [];
}

class LoadFavoritesEvent extends FavoritesEvent {}

class ToggleFavoriteEvent extends FavoritesEvent {
  final PostHive post;

  const ToggleFavoriteEvent(this.post);

  @override
  List<Object?> get props => [post];
}

class RemoveFavoriteEvent extends FavoritesEvent {
  final int postId;

  const RemoveFavoriteEvent(this.postId);

  @override
  List<Object?> get props => [postId];
}
