import 'package:flutter/material.dart';
import 'package:pokemon_practice/screens/home.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Pokemon practice",
      themeMode: ThemeMode.dark,
      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blueGrey, brightness: Brightness.dark),
      ),
      debugShowCheckedModeBanner: false,
      home: const Scaffold(body: Center(child: Home())),
    );
  }
}
