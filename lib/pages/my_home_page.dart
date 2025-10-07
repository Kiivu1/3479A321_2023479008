import 'package:flutter/material.dart';
import 'package:lab_21_08_25/pages/list_art.dart';
import 'package:lab_21_08_25/pages/about.dart';
import 'package:lab_21_08_25/pages/pixel_art_screen.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 10;
  int _counterStart = 10;

  Color _bgColor = Colors.white;
  Color _colorB = Colors.purple;
  
  void _incrementCounter() { setState(() { _counter++;}); }
  void _decreaseCounter() { setState((){ _counter--;}); }
  void _resetCounter(){ setState((){ _counter = _counterStart; }); }
  void _changeColor(){ setState((){ _bgColor = _colorB; }); }

  void _goToListArt(){
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => ListArtScreen()),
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
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              //const Text('Pixel Art sobre una grilla personalizable'),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children:[
                    Image.asset('assets/images/Pixel-Art-Hot-Pepper-2-1.webp', width: 400, height: 400, fit: BoxFit.cover,),
                    Image.asset('assets/images/Pixel-Art-Pizza-2.webp', width: 400, height: 400, fit: BoxFit.cover,),
                    Image.asset('assets/images/Pixel-Art-Watermelon-3.webp', width: 400, height: 400, fit: BoxFit.cover,),
                  ]
                ),
              ),
              // Text( '$_counter', style: Theme.of(context).textTheme.headlineMedium, ),
              ..._makeArtButtons()
            ],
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

  List<Widget> _makeFooterButtons(){
    return [
      FloatingActionButton(
        onPressed: _incrementCounter,
        tooltip: 'Increase',
        child: const Icon(Icons.add),
      ),
      FloatingActionButton(
        onPressed: _decreaseCounter,
        tooltip: 'Decrease',
        child: const Icon(Icons.remove),
      ),
      FloatingActionButton(
        onPressed: _resetCounter,
        tooltip: 'Reset',
        child: const Icon(Icons.refresh),
      ),
      FloatingActionButton(
        onPressed: _changeColor,
        tooltip: 'Change Color',
        child: const Icon(Icons.brush),
      )
    ];
  }
}