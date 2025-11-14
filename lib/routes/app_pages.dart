import 'package:flutter/material.dart';
import 'package:ns_devil/routes/app_router.dart';
import 'package:ns_devil/screens/form_screen.dart';
import 'package:ns_devil/screens/pagination_screen.dart';

class AppPages {
  static Map<String, WidgetBuilder> routes = {
   // AppRoutes.home: (context) => const HomePage(),
    AppRoutes.pagination: (context) => const PaginationPage(),
    AppRoutes.favorite: (context) => const AddFormPage(),
  };
}

// Example Home Page to navigate to Pagination
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Home")),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            Navigator.pushNamed(context, AppRoutes.pagination);
          },
          child: const Text("Go to Pagination Page"),
        ),
      ),
    );
  }
}
