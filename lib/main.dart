import 'package:flutter/material.dart';
import 'package:lab_21_08_25/pages/list_art.dart';
import 'package:lab_21_08_25/pages/my_home_page.dart';
import 'package:logger/logger.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {

    var logger = Logger();
    logger.d("Logger esta funcionando");

    return MaterialApp(
      title: '2023479008',
      theme: ThemeData(
        fontFamily: 'Minecraft',
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.greenAccent),
      ),
      //home: ListArtScreen(),
      home: const MyHomePage(title: 'Titulo'),
    );
  }
}

