import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';
import 'dart:io';
import 'package:lab_21_08_25/providers/configdata.dart';
import 'package:provider/provider.dart';

class ListArtScreen extends StatefulWidget{
  const ListArtScreen({super.key, required this.title});

  final String title;

  @override
  State<ListArtScreen> createState() => _ListArtScreen();
}

class _ListArtScreen extends State<ListArtScreen> {
  @override
  Widget build (BuildContext context){

    final creationPaths = context.watch<ConfigurationData>().creations;


    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
      ),
      body: ListView.builder(
        itemCount: creationPaths.length,
        itemBuilder: (context, index){
          final filePath = creationPaths[index];

          return ListTile(
            leading: SizedBox(
              width: 50, height: 50,
              child: Image.file(
                File(filePath), fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace){
                  return const Icon(Icons.error, color: Colors.red,);
                }
              )
            ),
            title: Text(filePath.split('/').last),
            subtitle: Text('Ruta: $filePath'),
          );
        }
      ),
      floatingActionButton: ElevatedButton(
        onPressed: (){ Navigator.pop(context);},
        child: const Text('Volver'),
      ),

    );
  }
}