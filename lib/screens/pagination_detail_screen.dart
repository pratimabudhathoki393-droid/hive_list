import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import 'package:ns_devil/models/pagination_model.dart';

class PaginationDetailScreen extends StatefulWidget {
  final PaginationModel post;

  const PaginationDetailScreen({super.key, required this.post});

  @override
  State<PaginationDetailScreen> createState() => _PaginationDetailScreenState();
}

class _PaginationDetailScreenState extends State<PaginationDetailScreen> {
  late PaginationModel _post;
  final TextEditingController _titleController = TextEditingController();
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    _post = widget.post;
    _titleController.text = _post.title ?? "";
  }

  Future<void> _savePost() async {
    setState(() => _saving = true);

    try {
      // Update the post title locally
      _post.title = _titleController.text;

      // Optional: if you want to call API to save:
      // await Dio().put(
      //   'https://jsonplaceholder.typicode.com/posts/${_post.id}',
      //   data: _post.toJson(),
      // );

      // Return updated post back to previous screen
      Navigator.pop(context, _post);
    } catch (e) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text("Error: $e")));
    } finally {
      setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Post Details"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Title:",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _titleController,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              "Body:",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 8),
            Text(_post.body ?? ""),
            const SizedBox(height: 16),
            Text(
              "User ID: ${_post.userId ?? ''}",
              style: const TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _saving ? null : _savePost,
                child: _saving
                    ? const CircularProgressIndicator(
                        color: Colors.white,
                      )
                    : const Text("Save Changes"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
