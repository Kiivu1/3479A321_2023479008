import 'package:flutter/material.dart';
import 'package:logger/logger.dart';
import 'package:lab_21_08_25/providers/configdata.dart';
import 'package:provider/provider.dart';

class PixelArtConfigScreen extends StatefulWidget {
  const PixelArtConfigScreen({super.key, required this.title});

  final String title;

  @override
  State<PixelArtConfigScreen> createState() => _PixelArtConfigScreen();
}

class _PixelArtConfigScreen extends State<PixelArtConfigScreen> {
  var log = Logger();
  //context.read<ConfigurationData>().setSize(int.parse(value!));

  int _sizeGrid = 12;

  final sizes = ['16x16', '18x18', '20x20'];
  String? value = '16x16';

  @override
  Widget build(BuildContext context){
    log.d("Widget did this: build");
    
    return Scaffold(
      appBar: AppBar(title: Text(widget.title)),
      body: Center(
        child: DropdownButton<String>(
          value: value,
          items: sizes.map(buildMenuItem).toList(),
          onChanged: (newValue){
            if(newValue != null){
              setState(() {
                this.value = newValue;
                final String sizeString = newValue.split('x')[0];
                context.read<ConfigurationData>().setSize(int.parse(sizeString));
              });
            }
          }
        ),
      )
    );
  }

  DropdownMenuItem<String> buildMenuItem(String item){
    return DropdownMenuItem(
      value: item,
      child: Text(item),
    );
  }
}