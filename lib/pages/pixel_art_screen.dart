import 'package:flutter/material.dart';
import 'package:logger/logger.dart';
import 'package:lab_21_08_25/providers/configdata.dart';
import 'package:provider/provider.dart';
import 'package:lab_21_08_25/pages/pixel_art_screen_config.dart';
import 'package:path_provider/path_provider.dart';
import 'dart:ui' as ui;
import 'dart:io';
import 'package:share_plus/share_plus.dart';


class PixelArtScreen extends StatefulWidget {
  const PixelArtScreen({super.key, required this.title});

  final String title;

  @override
  State<PixelArtScreen> createState() => _PixelArtScreen();
}

class _PixelArtScreen extends State<PixelArtScreen> {
  var log = Logger();
  int _sizeGrid = 12;
  Color _selectedColor = Colors.black;

  final List<Color> _listColors = [
    Colors.black,
    Colors.white,
    Colors.red,
    Colors.orange,
    Colors.yellow,
    Colors.green,
    Colors.blue,
    Colors.indigo,
    Colors.purple,
    Colors.brown,
    Colors.grey,
    Colors.pink,
  ];

  late List<Color> _cellColors = List<Color>.generate(
    _sizeGrid*_sizeGrid,
    (index) => Colors.transparent,
  );


  Future<void> _savePixelArt() async {
    final recorder = ui.PictureRecorder();
    final canvas = Canvas(recorder, Rect.fromLTWH(0,0, _sizeGrid*20.0, _sizeGrid*20.0));
    for(int row = 0; row < _sizeGrid; row++){
      for(int col = 0; col < _sizeGrid; col++){
        final color = _cellColors[row *_sizeGrid + col].value;
        final paint = Paint()..color = Color(color);
        final rect = Rect.fromLTWH(col*20.0, row*20.0, 20.0, 20.0);
        canvas.drawRect(rect, paint);
      }
    }
    
    final picture = recorder.endRecording();
    final image = await picture.toImage(_sizeGrid*20, _sizeGrid*20);
    final byteData = await image.toByteData(format: ui.ImageByteFormat.png);
    final imageBytes = byteData!.buffer.asUint8List();

    final directory = await getApplicationDocumentsDirectory();
    final filePath = '${directory.path}/pixel_art_${DateTime.now().millisecondsSinceEpoch}.png';

    final file = File(filePath);
    await file.writeAsBytes(imageBytes);

    log.d("Pixel art saved to: $filePath");

    context.read<ConfigurationData>().addCreation(filePath);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Pixel art saved to: $filePath')),
    );
  }


  Future<void> _sharePixelArt(String filePath) async {
    try {
      await Share.shareXFiles(
        [XFile(filePath)],
        text: 'Mira mi ultima creacion de pixel',
        subject: 'Pixel Art Compartido',
      );
      log.d('Opening share dialog for: $filePath');
    } catch (e) {
      log.e('Error sharing: $e');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('No s epudo compartir la imagen: $e')),
      );
    }
  }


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

    final newSize = context.watch<ConfigurationData>().size;

    if (_sizeGrid != newSize) {
      setState(() {
        _sizeGrid = newSize;
        // IMPORTANT: Reinitialize cellColors for the new grid size
        _cellColors = List<Color>.generate(
          _sizeGrid * _sizeGrid,
          (index) => Colors.transparent,
        );
      });
      log.d("Grid size updated to: $_sizeGrid");
    }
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

    final config = context.watch<ConfigurationData>();
    final bool showNumbers = config.isNumbersShowing;

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),

      ),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('$_sizeGrid x $_sizeGrid'),
                  SizedBox(width: 8),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8.0),
                      child: TextField(
                        decoration: const InputDecoration(
                          hintText:  'Enter Title',
                          border: OutlineInputBorder(),
                        ),
                        onSubmitted: (value){
                          log.d('Title entered: $value');
                        },
                      )
                    )
                  ),
                  ElevatedButton(onPressed: (){
                    log.d('Button Pressed');
                    },
                    child: const Text('Submit'),
                  ),
                ],
              ),
            ),
            Expanded(
              child: GridView.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: _sizeGrid,
                ),
                itemCount: _sizeGrid*_sizeGrid,
                itemBuilder: (context, index){
                  return GestureDetector(
                    onTap: (){
                      setState((){
                        _cellColors[index] = _selectedColor;
                      });
                    },
                    child: Container(
                      margin: const EdgeInsets.all(1),
                      color: _cellColors[index],
                      child: Center(
                        child: showNumbers ? Text(
                          '$index',
                          style: TextStyle(
                            color: _cellColors[index] == Colors.black ? Colors.white: Colors.black,
                          )
                        ): SizedBox.shrink(),
                      ),
                    ),
                  );
                },
              )
            ),
            //PONER EL FOOTEWR WITH SELECTABLE COLOR
            Container(
              padding: const EdgeInsets.symmetric(vertical: 8),
              color: Colors.grey[200],
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: _listColors.map((color) {
                    final bool isSelected = color == _selectedColor;
                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          _selectedColor = color;
                        });
                      },
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        margin: const EdgeInsets.symmetric(horizontal: 4),
                        padding: EdgeInsets.all(isSelected? 12: 8),
                        decoration: BoxDecoration(
                          color: color,
                          shape: BoxShape.circle,
                          border: isSelected
                              ? Border.all(color: Colors.black, width: 3)
                              : null,
                        ),
                        width: isSelected ? 36: 28,
                        height: isSelected ? 36 : 28,
                      ),
                    );
                  }).toList(),
                ),
              )
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [    
                ElevatedButton(
                  onPressed: _goToPixelConfig,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Icon(Icons.settings),
                      Text('Configuration'),
                    ],
                  ),
                ),
                ElevatedButton(
                  onPressed: _savePixelArt,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Icon(Icons.save),
                      Text('Save')
                    ]
                  )
                ),
                ElevatedButton(
                  onPressed: () {
                    final lastPath = context.read<ConfigurationData>().lastCreationPath;
                    if(lastPath != null){
                      _sharePixelArt(lastPath);
                    }
                  },
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Icon(Icons.share),
                      Text('Share')
                    ]
                  )
                ),

              ]
            ),
          ]
        )
      ),
    );
  }
}