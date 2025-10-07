import 'package:flutter/material.dart';
import 'package:lab_21_08_25/pages/my_home_page.dart';
import 'package:logger/logger.dart';
// Note: Ensure this path is correct:
import 'package:lab_21_08_25/providers/configdata.dart'; 
import 'package:provider/provider.dart';


void main() {
  runApp(
	ChangeNotifierProvider(
	  create: (context) => ConfigurationData(), // <-- Single Provider instance
	  child: const MyApp()
	)
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {

	var logger = Logger();
	logger.d("Logger esta funcionando");

	return MaterialApp( // <-- Directly return MaterialApp
	  title: '2023479008',
	  theme: ThemeData(
		primarySwatch: Colors.blue,
	  ),
	  home: const MyHomePage(title: 'Titulo'),
	);
  }
}