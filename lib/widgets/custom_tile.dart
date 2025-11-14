import 'package:flutter/material.dart';
import 'package:ns_devil/models/pagination_model.dart';

class CustomTile extends StatefulWidget {
  final PaginationModel? post;

  const CustomTile({super.key, this.post});

  @override
  State<CustomTile> createState() => _CustomTileState();
}

class _CustomTileState extends State<CustomTile> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    final post = widget.post;

    if (post == null) return const SizedBox();

    final truncatedBody =
        post.body != null && post.body!.length > 120 && !_expanded
            ? "${post.body!.substring(0, 120)}..."
            : post.body;

    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 3,
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Title
            Text(
              post.title ?? "",
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 6),

            // Body
            if (truncatedBody != null)
              GestureDetector(
                onTap: () => setState(() => _expanded = !_expanded),
                child: Text(
                  truncatedBody,
                  style: const TextStyle(fontSize: 14, color: Colors.black87),
                ),
              ),

            if (post.body != null && post.body!.length > 120)
              TextButton(
                onPressed: () => setState(() => _expanded = !_expanded),
                child: Text(_expanded ? "See Less" : "See More"),
              ),

            const Divider(),

            // User Info
            Text(
              "User #${post.userId ?? ''}",
              style: const TextStyle(
                fontWeight: FontWeight.w500,
                color: Colors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
