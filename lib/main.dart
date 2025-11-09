import 'package:application/views/home_page.dart';
import 'package:application/views/home_with_sidebar.dart';
import 'package:application/views/welcome_page.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(fontFamily: 'Baloo'),
      home: const HomePage(),
      routes: {'/welcome': (context) => const HomeWithSidebar()},
    );
  }
}
