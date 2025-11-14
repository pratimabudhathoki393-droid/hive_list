import 'package:hive/hive.dart';
import '../../models/pagination_model.dart';

part 'post_hive.g.dart';

@HiveType(typeId: 0)
class PostHive extends HiveObject {
  @HiveField(0)
  final int? id;

  @HiveField(1)
  final String? title;

  @HiveField(2)
  final String? body;

  @HiveField(3)
  final int? userId;

  PostHive({
    this.id,
    this.title,
    this.body,
    this.userId,
  });

  // Convert from API model (PaginationModel) to Hive model
  factory PostHive.fromApiPost(PaginationModel apiPost) => PostHive(
        id: apiPost.id,
        title: apiPost.title,
        body: apiPost.body,
        userId: apiPost.userId,
      );

  // Convert back to API model (PaginationModel)
  PaginationModel toApiPost() => PaginationModel(
        id: id,
        title: title,
        body: body,
        userId: userId,
      );
}
