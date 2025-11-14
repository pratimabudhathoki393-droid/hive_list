import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ns_devil/bloc/favotites_bloc/favorite-event.dart';
import 'package:ns_devil/bloc/favotites_bloc/favorite_bloc.dart';
import 'package:ns_devil/bloc/form_bloc/from_bloc.dart';
import 'package:ns_devil/bloc/pagination_bloc/pagination_bloc.dart';
import 'package:ns_devil/bloc/search_bloc/search_bloc.dart';
import 'package:ns_devil/hive/post_hive.dart';
import 'package:ns_devil/repository/from_repository.dart';

import 'package:ns_devil/repository/pagination_repository.dart';
import 'package:ns_devil/repository/search_repository.dart';
import 'package:ns_devil/service/from_service.dart';
import 'package:ns_devil/service/pagination_service.dart';
import 'package:ns_devil/service/search_service.dart';
import 'package:hive/hive.dart';

class MultipleBlocProviders extends StatelessWidget {
  final Widget child;
  final Box<PostHive> favoritesBox;

  const MultipleBlocProviders({
    super.key,
    required this.child,
    required this.favoritesBox,
  });

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<PaginationBloc>(
          create: (context) => PaginationBloc(
            repository: PaginationRepository(PaginationService()),
          ),
        ),
        BlocProvider(
          create: (_) => FormBloc(repository: FormRepository(FormService())),
        ),
        BlocProvider<FavoritesBloc>(
          create: (context) =>
              FavoritesBloc(favoritesBox)..add(LoadFavoritesEvent()),
        ),
      ],
      child: child,
    );
  }
}
