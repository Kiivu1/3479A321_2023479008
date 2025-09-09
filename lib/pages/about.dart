import 'package:flutter/material.dart';


class AboutScreen extends StatelessWidget {
  @override
  Widget build (BuildContext context){
    return Scaffold(
      appBar: AppBar(
        title: Text('Informacion del creador'),
      ),
      body: Center(
        child: Card(
          elevation: 20,
          color: Colors.blue,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              Text( 'Informacion del creador detras la aplicacion', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),),
              Text('Ivan Eduardo Obando Alcayaga', style: TextStyle(fontSize: 18, fontWeight: FontWeight.normal),),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: (){ Navigator.pop(context);},
                child: const Text('Volver'),
              ),
            ]
          ),
        )
        
        
      ),
    );
  }
}

/*
class _MyAboutPageState extends State<AboutScreen>{

}
*/