import 'package:flutter/material.dart';


class ListCreationScreen extends StatelessWidget {
  @override
  Widget build (BuildContext context){
    return Scaffold(
      appBar: AppBar(
        title: Text('List of creation'),
      ),
      body: Center(
        child: Text(
          'Lista de creaciones hechas',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}

