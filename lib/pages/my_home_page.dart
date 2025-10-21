import 'package:flutter/material.dart';
import 'package:lab_21_08_25/pages/list_art.dart';
import 'package:lab_21_08_25/pages/about.dart';
import 'package:lab_21_08_25/pages/pixel_art_screen.dart';
import 'package:path_provider/path_provider.dart';
import 'dart:io';
import 'package:lab_21_08_25/providers/configdata.dart';
import 'package:provider/provider.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {

  Color _bgColor = Colors.purple;

  void _goToListArt(){
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => ListArtScreen(title: 'List of Pixel Art',)),
    );
  }

  void _goToAbout(){
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => AboutScreen()),
    );
  }

  void _goToPixelArt(){
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => PixelArtScreen(title: 'Pixel Art Screen'))
    );
  }


  @override
  Widget build(BuildContext context) {

    final creationPaths = context.watch<ConfigurationData>().creations;
    Widget imageLast;

    if(creationPaths.isNotEmpty){
      final lastImagePath = creationPaths.first;

      imageLast = Image.file(
        File(lastImagePath),
        width: 400,
        height: 400,
        fit: BoxFit.cover
      );
    }
    else{ //imagen ultima
      imageLast = Image.asset('assets/images/Pixel-Art-Hot-Pepper-2-1.webp', width: 400, height: 400, fit: BoxFit.cover,);
    }

    return Scaffold(
      appBar: AppBar(
        backgroundColor: _bgColor,
        title: Text(widget.title),
        actions: [
          IconButton(
            icon: const Icon(Icons.info_outline),
            tooltip: 'About',
            onPressed: _goToAbout,
          ),
        ]
      ),
      body: Center(
        child: Card(
          elevation: 20,
          color: Colors.purple,
          child: SingleChildScrollView(
            scrollDirection: Axis.vertical,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                //_imageScrollSidePreview(),
                imageLast,              //Preview de la ultima imagen
                ..._makeArtButtons()
              ],
            ),
          ), 
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _goToPixelArt,
        tooltip: 'go to pixel art',
        child: const Icon(Icons.edit),
      ),
      //persistentFooterButtons: [ ..._makeFooterButtons() ],
    );
  }

  Widget _imageScrollSidePreview(){
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children:[
          Image.asset('assets/images/Pixel-Art-Hot-Pepper-2-1.webp', width: 400, height: 400, fit: BoxFit.cover,),
          Image.asset('assets/images/Pixel-Art-Pizza-2.webp', width: 400, height: 400, fit: BoxFit.cover,),
          Image.asset('assets/images/Pixel-Art-Watermelon-3.webp', width: 400, height: 400, fit: BoxFit.cover,),
        ]
      ),
    );
  }

  List<Widget> _makeArtButtons(){
    return[
       Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          ElevatedButton(
            onPressed: _goToListArt,
            child: const Icon(Icons.add),
          ),
          ElevatedButton(
            onPressed: null,
            child: const Icon(Icons.share)
          )
        ],
      ),
    ];
  }

}