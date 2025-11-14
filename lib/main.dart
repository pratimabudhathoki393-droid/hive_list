import 'package:flutter/material.dart';

import 'package:hive_flutter/hive_flutter.dart';
import 'package:ns_devil/core/utils/bloc_provider.dart';
import 'package:ns_devil/hive/post_hive.dart';

import 'package:ns_devil/routes/app_pages.dart';
import 'package:ns_devil/routes/app_router.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Hive
  await Hive.initFlutter();

  // Register adapter
  Hive.registerAdapter(PostHiveAdapter());
  try {
    // ignore: unused_local_variable
    final favoritesBox = await Hive.openBox<PostHive>('favoritesBox');
  } catch (e) {
    await Hive.deleteBoxFromDisk('favoritesBox');
  }

  final favoritesBox = await Hive.openBox<PostHive>('favoritesBox');

  runApp(MyApp(favoritesBox: favoritesBox));
}

class MyApp extends StatelessWidget {
  final Box<PostHive> favoritesBox;

  const MyApp({super.key, required this.favoritesBox});

  @override
  Widget build(BuildContext context) {
    return MultipleBlocProviders(
      favoritesBox: favoritesBox,
      child: MaterialApp(
        title: 'Home',
        debugShowCheckedModeBanner: false,
        initialRoute: AppRoutes.pagination,
        routes: AppPages.routes,
      ),
    );
  }
}
