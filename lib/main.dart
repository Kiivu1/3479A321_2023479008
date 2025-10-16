import 'package:flutter/material.dart';
import 'package:lab_21_08_25/pages/my_home_page.dart';
import 'package:logger/logger.dart';
import 'package:lab_21_08_25/providers/configdata.dart'; 
import 'package:provider/provider.dart';
import 'package:lab_21_08_25/services/preferences.dart'; 


void main() {
  runApp(
    const MyApp()
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {

    var logger = Logger();
    logger.d("Logger esta funcionando");

    return ChangeNotifierProvider(
      create: (context) => ConfigurationData(SharedPreferencesService()),
      child: MaterialApp( // <-- Directly return MaterialApp
        title: '2023479008',
        theme: ThemeData(
        primarySwatch: Colors.blue,
        ),
        home: const MyHomePage(title: 'Titulo'),
      )
    );
    /*
    return 
    */
  }
}