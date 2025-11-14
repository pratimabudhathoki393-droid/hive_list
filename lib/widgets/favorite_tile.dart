// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import '../bloc/favotites_bloc/favorite_bloc.dart';
// import '../bloc/favotites_bloc/favorite-event.dart';
// import '../bloc/favotites_bloc/favorite_state.dart';
// import '../core/utils/hive_setup.dart'; // PostHive

// class FavoriteTile extends StatelessWidget {
//   final PostHive post;

//   const FavoriteTile({super.key, required this.post});

//   @override
//   Widget build(BuildContext context) {
//     return BlocBuilder<FavoritesBloc, FavoritesState>(
//       builder: (context, state) {
//         final isFavorite = state is FavoritesLoaded
//             ? state.favorites.any((p) => p.id == post.id)
//             : false;

//         return IconButton(
//           icon: Icon(
//             isFavorite ? Icons.favorite : Icons.favorite_border,
//             color: isFavorite ? Colors.red : null,
//           ),
//           onPressed: () {
//             context.read<FavoritesBloc>().add(ToggleFavoriteEvent(post));
//           },
//         );
//       },
//     );
//   }
// }
