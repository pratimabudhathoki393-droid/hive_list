// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:ns_devil/bloc/pagination_bloc/pagination_bloc.dart';
// import 'package:ns_devil/bloc/pagination_bloc/pagination_event.dart';
// import 'package:ns_devil/bloc/pagination_bloc/pagination_state.dart';
// import 'package:ns_devil/models/pagination_model.dart';
// import 'package:ns_devil/repository/pagination_repository.dart';
// import 'package:ns_devil/screens/pagination_detail_screen.dart';
// import 'package:ns_devil/service/pagination_service.dart';

// import 'package:ns_devil/routes/app_router.dart';

// import 'package:ns_devil/widgets/customAppbar.dart';
// import 'package:ns_devil/widgets/custom_tile.dart';
// import 'package:ns_devil/widgets/search_bar_widget.dart';

// class PaginationPage extends StatefulWidget {
//   const PaginationPage({super.key});

//   @override
//   State<PaginationPage> createState() => _PaginationPageState();
// }

// class _PaginationPageState extends State<PaginationPage> {
//   final ScrollController _scrollController = ScrollController();
//   final TextEditingController _searchController = TextEditingController();

//   List<PaginationModel> _allPosts = []; // keep full data
//   List<PaginationModel> _filteredPosts = []; // for search filter

//   @override
//   void initState() {
//     super.initState();
//     _loadInitial();
//     _scrollController.addListener(_onScroll);
//   }

//   void _loadInitial() {
//     context.read<PaginationBloc>().add(FetchPostsEvent());
//   }

//   void _onScroll() {
//     // You can implement load more here if needed later
//     // For now, we just fetch once
//   }

//   void _onSearchChanged(String query) {
//     setState(() {
//       if (query.isEmpty) {
//         _filteredPosts = _allPosts;
//       } else {
//         _filteredPosts = _allPosts
//             .where((post) =>
//                 (post.title ?? "").toLowerCase().contains(query.toLowerCase()))
//             .toList();
//       }
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return BlocProvider(
//       create: (_) => PaginationBloc(
//         repository: PaginationRepository(PaginationService()),
//       )..add(FetchPostsEvent()), // initial fetch
//       child: Scaffold(
//         body: Column(
//           children: [
//             CustomAppBar(
//               leadingIcon: Icons.arrow_back_ios,
//               text: "Lists",
//               trailingIcon: Icons.add,
//               onTrailingPressed: () {
//                 Navigator.pushNamed(context, AppRoutes.favorite);
//               },
//             ),
//             SearchBarWidget(
//               controller: _searchController,
//               onChanged: _onSearchChanged,
//             ),
//             Expanded(
//               child: BlocBuilder<PaginationBloc, PaginationState>(
//                 builder: (context, state) {
//                   if (state is PaginationLoading) {
//                     return const Center(child: CircularProgressIndicator());
//                   } else if (state is PaginationError) {
//                     return Center(child: Text("Error: ${state.message}"));
//                   } else if (state is PaginationLoaded) {
//                     _allPosts = state.posts;
//                     if (_searchController.text.isEmpty) {
//                       _filteredPosts = _allPosts;
//                     }
//                     return _buildPostsList(_filteredPosts);
//                   }
//                   return const SizedBox();
//                 },
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildPostsList(List<PaginationModel> posts) {
//     return ListView.builder(
//       controller: _scrollController,
//       itemCount: posts.length,
//       itemBuilder: (context, index) {
//         final post = posts[index];

//         return GestureDetector(
//           onTap: () async {
//             final updatedPost = await Navigator.push(
//               context,
//               MaterialPageRoute(
//                 builder: (_) => PaginationDetailScreen(post: post),
//               ),
//             );

//             if (updatedPost != null && updatedPost is PaginationModel) {
//               setState(() {
//                 // Update the list locally
//                 posts[index] = updatedPost;
//                 _allPosts[index] = updatedPost;
//                 _filteredPosts = _allPosts;
//               });
//             }
//           },
//           child: CustomTile(post: post),
//         );
//       },
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ns_devil/bloc/pagination_bloc/pagination_bloc.dart';
import 'package:ns_devil/bloc/pagination_bloc/pagination_event.dart';
import 'package:ns_devil/bloc/pagination_bloc/pagination_state.dart';
import 'package:ns_devil/models/pagination_model.dart';
import 'package:ns_devil/repository/pagination_repository.dart';
import 'package:ns_devil/screens/form_screen.dart';
import 'package:ns_devil/screens/pagination_detail_screen.dart';
import 'package:ns_devil/service/pagination_service.dart';
import 'package:ns_devil/widgets/customAppbar.dart';
import 'package:ns_devil/widgets/custom_tile.dart';
import 'package:ns_devil/widgets/search_bar_widget.dart';

class PaginationPage extends StatefulWidget {
  const PaginationPage({super.key});

  @override
  State<PaginationPage> createState() => _PaginationPageState();
}

class _PaginationPageState extends State<PaginationPage> {
  final ScrollController _scrollController = ScrollController();
  final TextEditingController _searchController = TextEditingController();

  List<PaginationModel> _allPosts = [];
  List<PaginationModel> _filteredPosts = [];

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  void _loadPosts() {
    context.read<PaginationBloc>().add(FetchPostsEvent());
  }

  Future<void> _refresh() async {
    // Just trigger Bloc to fetch posts again
    _loadPosts();
  }

  void _onScroll() {
    // Optional: implement load more if needed
  }

  void _onSearchChanged(String query) {
    setState(() {
      if (query.isEmpty) {
        _filteredPosts = List.from(_allPosts);
      } else {
        _filteredPosts = _allPosts
            .where((post) =>
                (post.title ?? "").toLowerCase().contains(query.toLowerCase()))
            .toList();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => PaginationBloc(
        repository: PaginationRepository(PaginationService()),
      )..add(FetchPostsEvent()),
      child: Scaffold(
        body: Column(
          children: [
            CustomAppBar(
              leadingIcon: Icons.arrow_back_ios,
              text: "Lists",
              trailingIcon: Icons.add,
              onTrailingPressed: () async {
                final newPost = await Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const AddFormPage()),
                );

                if (newPost != null && newPost is PaginationModel) {
                  setState(() {
                    _allPosts.insert(0, newPost);
                    _filteredPosts = List.from(_allPosts);
                  });
                }
              },
            ),
            SearchBarWidget(
              controller: _searchController,
              onChanged: _onSearchChanged,
            ),
            Expanded(
              child: RefreshIndicator(
                onRefresh: _refresh,
                child: BlocBuilder<PaginationBloc, PaginationState>(
                  builder: (context, state) {
                    if (state is PaginationLoading && _allPosts.isEmpty) {
                      return const Center(child: CircularProgressIndicator());
                    } else if (state is PaginationError) {
                      return Center(child: Text("Error: ${state.message}"));
                    } else if (state is PaginationLoaded) {
                      _allPosts = state.posts;
                      if (_searchController.text.isEmpty) {
                        _filteredPosts = List.from(_allPosts);
                      }
                      return _buildPostsList(_filteredPosts);
                    }

                    // fallback to show existing posts if available
                    return _filteredPosts.isNotEmpty
                        ? _buildPostsList(_filteredPosts)
                        : const Center(child: Text("No posts available"));
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPostsList(List<PaginationModel> posts) {
    if (posts.isEmpty) {
      return const Center(child: Text("No posts available"));
    }

    return ListView.builder(
      controller: _scrollController,
      itemCount: posts.length,
      itemBuilder: (context, index) {
        if (index >= posts.length) return const SizedBox(); // safety check

        final post = posts[index];

        return GestureDetector(
          onTap: () async {
            final updatedPost = await Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => PaginationDetailScreen(post: post),
              ),
            );

            if (updatedPost != null && updatedPost is PaginationModel) {
              setState(() {
                posts[index] = updatedPost;
                _allPosts[index] = updatedPost;
                _filteredPosts = List.from(_allPosts);
              });
            }
          },
          child: CustomTile(post: post),
        );
      },
    );
  }
}
