import 'package:flutter/material.dart';
import 'domain/fossil_repository.dart';
import 'ui/unreviewed_list_screen.dart';

class App extends StatelessWidget {
  final FossilRepository repo;
  const App({super.key, required this.repo});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Expert Review',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF6DBB6D)),
      ),
      home: UnreviewedListScreen(repo: repo),
    );
  }
}
