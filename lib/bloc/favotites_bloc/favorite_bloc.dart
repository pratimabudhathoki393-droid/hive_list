


import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive/hive.dart';
import 'package:ns_devil/hive/post_hive.dart';

import 'favorite-event.dart';
import 'favorite_state.dart';

class FavoritesBloc extends Bloc<FavoritesEvent, FavoritesState> {
  final Box<PostHive> favoritesBox;

  FavoritesBloc(this.favoritesBox) : super(FavoritesInitial()) {
    on<LoadFavoritesEvent>(_onLoadFavorites);
    on<ToggleFavoriteEvent>(_onToggleFavorite);
    on<RemoveFavoriteEvent>(_onRemoveFavorite);
  }

  void _onLoadFavorites(
      LoadFavoritesEvent event, Emitter<FavoritesState> emit) {
    final favorites = favoritesBox.values.toList();
    emit(FavoritesLoaded(favorites: favorites));
  }

  void _onToggleFavorite(
      ToggleFavoriteEvent event, Emitter<FavoritesState> emit) {
    if (favoritesBox.containsKey(event.post.id)) {
      favoritesBox.delete(event.post.id);
    } else {
      favoritesBox.put(event.post.id, event.post);
    }
    // Emit updated state directly instead of adding another event
    final favorites = favoritesBox.values.toList();
    emit(FavoritesLoaded(favorites: favorites));
  }

  void _onRemoveFavorite(
      RemoveFavoriteEvent event, Emitter<FavoritesState> emit) {
    favoritesBox.delete(event.postId);
    final favorites = favoritesBox.values.toList();
    emit(FavoritesLoaded(favorites: favorites));
  }
}
