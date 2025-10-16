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

  final sizes = ['16x16', '18x18', '20x20'];
  String? value = '16x16';

  @override
  Widget build(BuildContext context){
    log.d("Widget did this: build");

    final config = context.watch<ConfigurationData>(); 
    final bool currentShowNumbers = config.isNumbersShowing;
    final int currentSize = config.size;

    final String currentSizeString = '${currentSize}x$currentSize';
    
    return Scaffold(
      appBar: AppBar(title: Text(widget.title)),
      body: Center(
        child: Column(
          children: [
            Row(
              children: [
                Checkbox(
                  value: currentShowNumbers,
                  onChanged: (newValue){
                    setState(() {
                      context.read<ConfigurationData>().setShowNumbers(newValue ?? false);
                    });
                  }
                ),
                Text('¿Mostrar numeros en la grilla?')
              ]
            ),
            DropdownButton<String>(
              // 3. Use the live size string from the Provider for the value
              value: sizes.contains(currentSizeString) ? currentSizeString : sizes.first, // Ensure the value exists in the list
              items: sizes.map(buildMenuItem).toList(),
              onChanged: (newValue){
                if(newValue != null){
                  // No setState needed for the local 'value', as we use the provider's state
                  
                  final String sizeString = newValue.split('x')[0];
                  final int newSize = int.parse(sizeString);
                  
                  // 4. Update the Provider (which saves the preference and notifies listeners)
                  context.read<ConfigurationData>().setSize(newSize); 
                  log.d("Grid size changed to: $newSize");
                }
              }
            ),
          ]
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