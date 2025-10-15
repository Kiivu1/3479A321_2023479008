import 'package:flutter/material.dart';

class ConfigurationData extends ChangeNotifier{
  int _size = 18;
  int get size => _size;

  void setSize(int size) {
    this._size = size;
    notifyListeners();
  } 
}