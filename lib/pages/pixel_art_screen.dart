import 'package:flutter/material.dart';
import 'package:logger/logger.dart';
import 'package:lab_21_08_25/providers/configdata.dart';
import 'package:provider/provider.dart';
import 'package:lab_21_08_25/pages/pixel_art_screen_config.dart';
import 'package:path_provider/path_provider.dart';
import 'dart:ui' as ui;
import 'dart:io';
import 'dart:convert';
import 'package:share_plus/share_plus.dart';
import 'package:image_picker/image_picker.dart';
import 'package:lab_21_08_25/models/pixel_art.dart';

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
  File? _backgroundImage;
  //double _backgroundOpacity = 0.5;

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
  // Fragmento de código en _PixelArtScreen state

  // La función de serialización ya estaba correcta:
  String _serializeGridData(List<Color> cellColors){
    return cellColors.map((color) => color.value).join(',');
  }

  Future<void> _savePixelArt() async {
    final String artId = DateTime.now().millisecondsSinceEpoch.toString();
    final directory = await getApplicationDocumentsDirectory();
    
    log.d("Saving Pixel Art DATA (JSON)...");

    final String gridData = _serializeGridData(_cellColors);
    final int gridDimension = _sizeGrid;

    final pixelArtObject = PixelArt(
      id: artId,
      authorId: 'user_local',
      title: 'Mi Pixel Art ${DateTime.now().year}',
      description: 'Guardado localmente en ${DateTime.now()}',
      size: {'width': gridDimension, 'height': gridDimension},
      palette: _listColors.map((color) => color.value.toRadixString(16)).toList(),
      gridData: gridData,
      createdAt: DateTime.now(),
      lastModifiedAt: DateTime.now(),
    );

    final jsonString = jsonEncode(pixelArtObject.toJson());

    final jsonFileName = 'pixel_art_data_$artId.json'; 
    final jsonFilePath = '${directory.path}/$jsonFileName';

    final jsonFile = File(jsonFilePath);
    await jsonFile.writeAsString(jsonString);

    log.d("Pixel art DATA saved to: $jsonFilePath");


    log.d("Exporting Pixel Art Image (PNG)...");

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

    final pngFileName = 'pixel_art_img_$artId.png';
    final pngFilePath = '${directory.path}/$pngFileName'; // Usamos el ID único

    final pngFile = File(pngFilePath);
    await pngFile.writeAsBytes(imageBytes);

    log.d("Pixel art IMAGE saved to: $pngFilePath");
    context.read<ConfigurationData>().addCreation(pngFilePath);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Pixel art guardado como archivo JSON (progreso) y PNG (imagen) con el ID: $artId')),
    );
  }

  List<Color> _deserializeGridData(String gridData) {
    // Convertir el string separado por comas en una lista de ints
    final List<int> colorValues = gridData.split(',').map((s) => int.parse(s)).toList();
    // Convertir la lista de ints de vuelta a una lista de Color
    return colorValues.map((value) => Color(value)).toList();
  }

// Nueva Función para Cargar un Archivo Pixel Art
Future<void> _loadPixelArt(String filePath) async {
  try {
    final file = File(filePath);
    final jsonString = await file.readAsString();

    // Deserializar el JSON a Map
    final Map<String, dynamic> jsonMap = jsonDecode(jsonString);
    
    // Crear el objeto PixelArt desde el Map
    final PixelArt loadedArt = PixelArt.fromJson(jsonMap);

    // Actualizar el estado del widget
    setState(() {
      final int newSize = loadedArt.size['width'] as int;
      
      // 1. Actualizar el tamaño de la grilla si es necesario
      _sizeGrid = newSize; 
      
      // 2. Deserializar y actualizar los colores de la grilla
      _cellColors = _deserializeGridData(loadedArt.gridData);
      
      // 3. Podrías querer actualizar otros valores como la paleta, etc.
      // _listColors = loadedArt.palette.map((hex) => Color(int.parse(hex, radix: 16))).toList();
    });

    log.d("Pixel art loaded successfully from: $filePath");
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Pixel art loaded successfully!')),
    );

  } catch (e) {
    log.e('Error loading pixel art: $e');
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Failed to load pixel art: $e')),
    );
  }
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

  Future<void> _takePicture() async{
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.camera);

    if(pickedFile != null){
      final directory = await getApplicationDocumentsDirectory();
      final filePath = '${directory.path}/background_image.png';

      final newImage = File(pickedFile.path);
      if(_backgroundImage != null && _backgroundImage!.existsSync()){
        _backgroundImage!.deleteSync();
      }
      newImage.copySync(filePath);

      setState((){
        _backgroundImage = File(filePath);
      });
    }
  }

  void _deleteBackGroundPicture(){
    if(_backgroundImage != null && _backgroundImage!.existsSync()){
      _backgroundImage!.deleteSync();
    }
    setState((){
      _backgroundImage = null;
    });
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
    final double backgroundOpacity = config.backgroundOpacity;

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
              child: Stack(
                children:[
                  if (_backgroundImage != null)
                    Opacity(
                      opacity: backgroundOpacity,
                      child: Image.file(
                        _backgroundImage!,
                        width: double.infinity,
                        height: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),
                  GridView.builder(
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
                ]
              ),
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
            if (_backgroundImage != null)
              Column(
                children: [
                  Text('Adjust Opacity'),
                  Slider(
                    value: backgroundOpacity,
                    min: 0.0,
                    max: 1.0,
                    divisions: 10,
                    label: '${(backgroundOpacity * 100).round()}%',
                    onChanged: (value) {
                      setState(() {
                        context.read<ConfigurationData>().setBackgroundOpacity(value);
                      });
                    },
                  ),
                ],
              ),
            if (_backgroundImage != null)
              ElevatedButton.icon(
                onPressed: _deleteBackGroundPicture,
                icon: Icon(Icons.delete),
                label: Text('Delete Background Image'),
              ),
            ElevatedButton(
              onPressed: _takePicture,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Icon(Icons.camera_alt),
                  Text('Photo')
                ]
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