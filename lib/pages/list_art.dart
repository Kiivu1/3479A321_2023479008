import 'package:flutter/material.dart';


class ListArtScreen extends StatelessWidget {
  @override
  Widget build (BuildContext context){
    return Scaffold(
      appBar: AppBar(
        title: Text('Pixel Art List'),
      ),
      body: ListView.builder(
        itemCount: artList.length,
        itemBuilder: (context, index){
          return ListTile(
            leading: Image.asset(artList[index]),
            title: Text(artList[index]),
          );
        }
      ),
      floatingActionButton: ElevatedButton(
        onPressed: (){ Navigator.pop(context);},
        child: const Text('Volver'),
      ),

    );
  }
  
  final List<String> artList = [
    'assets/images/Pixel-Art-Hot-Pepper-2-1.webp',
    'assets/images/Pixel-Art-Pizza-2.webp',
    'assets/images/Pixel-Art-Watermelon-3.webp',
  ];

}