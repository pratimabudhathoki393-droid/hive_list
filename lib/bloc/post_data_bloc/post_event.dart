import 'package:flutter/material.dart';

abstract class PostEvent {}

class FetchPostsEvent extends PostEvent {
  final BuildContext context;
  FetchPostsEvent({required this.context});
}
