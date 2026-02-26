import 'package:flutter/material.dart';
import 'package:stateman/models/counter_model.dart';
import 'package:provider/provider.dart';
import 'views/home_page.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => CounterModel(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Incre Decre App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color.fromARGB(255, 8, 228, 74),
        ),
      ),
      home: const MyHomePage(title: 'Home Page'),
    );
  }
}
