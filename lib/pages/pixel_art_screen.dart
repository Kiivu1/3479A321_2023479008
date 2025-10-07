import 'package:flutter/material.dart';
import 'package:logger/logger.dart';
import 'package:lab_21_08_25/providers/configdata.dart';
import 'package:provider/provider.dart';
import 'package:lab_21_08_25/pages/pixel_art_screen_config.dart';

class PixelArtScreen extends StatefulWidget {
  const PixelArtScreen({super.key, required this.title});

  final String title;

  @override
  State<PixelArtScreen> createState() => _PixelArtScreen();
}

class _PixelArtScreen extends State<PixelArtScreen> {
  var log = Logger();

  int _sizeGrid = 12;

  void _goToPixelConfig(){
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => PixelArtConfigScreen(title: 'configuration')),
    );
  }

  @override
  void initState(){
    super.initState();
    log.d("Widget did this: Init State");

    _sizeGrid = context.read<ConfigurationData>().size;

    log.d("Tamaño de la grilla de PixelArt: " + _sizeGrid.toString());
  }

  @override
  void didChangeDependencies(){
    super.didChangeDependencies();
    log.d("Widget did this: didChangeDependencies");
  }

  @override
  void setState(VoidCallback fn){
    super.setState(fn);
    log.d("Widget did this: setState");
  }

  @override
  void didUpdateWidget(covariant PixelArtScreen oldWidget){
    super.didUpdateWidget(oldWidget);
    log.d("Widget did this: didUpdateWidget");
  }

  @override
  void deactivate(){
    super.deactivate();
    log.d("Widget did this: deactivate");
  }

  @override
  void dispose(){
    super.dispose();
    log.d("Widget did this: dispose");
  }

  @override
  void reassemble(){
    super.reassemble();
    log.d("Widget did this: reassemble");
  }

  @override
  Widget build(BuildContext context){
    log.d("Widget did this: build");

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),

      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Pantalla'),
            Text('Tamaño de la grilla de pixeles: $_sizeGrid'),
            ElevatedButton(onPressed: _goToPixelConfig, child: Text('Configuration'))
          ]
        ),
      )
    );
  }
}