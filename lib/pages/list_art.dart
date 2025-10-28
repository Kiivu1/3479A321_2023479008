import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';
import 'dart:io';
import 'dart:convert'; // Necesario para jsonDecode
import 'package:lab_21_08_25/providers/configdata.dart';
import 'package:provider/provider.dart';
import 'package:lab_21_08_25/models/pixel_art.dart'; // Asegúrate de importar tu modelo PixelArt

class ListArtScreen extends StatefulWidget{
  const ListArtScreen({super.key, required this.title});

  final String title;

  @override
  State<ListArtScreen> createState() => _ListArtScreen();
}

class _ListArtScreen extends State<ListArtScreen> {

  Future<PixelArt?> _loadArtMetadata(String pngFilePath) async {
    try {
      final parts = pngFilePath.split('_');
      final idWithExtension = parts.last; 
      final artId = idWithExtension.split('.').first;
      
      final directory = await getApplicationDocumentsDirectory();
      final jsonFileName = 'pixel_art_data_$artId.json';
      final jsonFilePath = '${directory.path}/$jsonFileName';
      
      final jsonFile = File(jsonFilePath);

      if (!await jsonFile.exists()) {
        print('Error: Archivo JSON de progreso no encontrado en: $jsonFilePath');
        return null;
      }

      // 3. Leer y deserializar el JSON.
      final jsonString = await jsonFile.readAsString();
      final Map<String, dynamic> jsonMap = jsonDecode(jsonString);
      
      return PixelArt.fromJson(jsonMap);

    } catch (e) {
      print('Error al cargar metadatos para $pngFilePath: $e');
      return null;
    }
  }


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

          return FutureBuilder<PixelArt?>(
            future: _loadArtMetadata(filePath),
            builder: (context, snapshot) {
              
              if (snapshot.connectionState == ConnectionState.waiting) {
                return ListTile(
                  leading: const SizedBox(
                    width: 50, height: 50,
                    child: Center(child: CircularProgressIndicator(strokeWidth: 2)),
                  ),
                  title: Text(filePath.split('/').last),
                  subtitle: const Text('Cargando metadatos...'),
                );
              }

              final PixelArt? artData = snapshot.data;
              
              return ListTile(
                leading: SizedBox(
                  width: 50, height: 50,
                  child: Image.file(
                    File(filePath), 
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace){
                      return const Icon(Icons.broken_image, color: Colors.red,);
                    }
                  )
                ),
                title: Text(artData?.title ?? filePath.split('/').last), 
                subtitle: Text(
                  artData != null
                    ? 'Tamaño: ${artData.size['width']}x${artData.size['height']} | Modificado: ${artData.lastModifiedAt.day}/${artData.lastModifiedAt.month}/${artData.lastModifiedAt.year}'
                    : 'Ruta: ${filePath.split('/').last} (Metadatos no encontrados)',
                ),
                trailing: const Icon(Icons.edit), // Icono para indicar que se puede editar
                onTap: () {
                  print('Abriendo ${artData?.title ?? 'Pixel Art'} para edición...');
                },
              );
            },
          );
        }
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: (){ Navigator.pop(context);},
        label: const Text('Volver'),
        icon: const Icon(Icons.arrow_back),
      ),
    );
  }
}