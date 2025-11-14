import 'package:flutter/material.dart';






abstract class SearchEvent {}

class FetchSearchEvent extends SearchEvent {
  final BuildContext context;
  final String query;
  final int skip;
  final int limit;
  final bool isLoadMore;

  FetchSearchEvent({
    required this.context,
    required this.query,
    required this.skip,
    required this.limit,
    this.isLoadMore = false,
  });
}

