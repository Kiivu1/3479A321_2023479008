import 'package:flutter/material.dart';
import 'package:lab_21_08_25/services/preferences.dart'; 

class ConfigurationData extends ChangeNotifier{

  final SharedPreferencesService _sharedPrefs;

  int _size = 18;
  bool _isCustomPaletteEnabled = false;
  bool _isNumbersShowing = true;
  List<String> _creations = [];
  String? _lastCreationPath;
  double _backgroundOpacity = 0.5;

  int get size => _size;
  bool get isCustomPaletteEnabled => _isCustomPaletteEnabled;
  bool get isNumbersShowing => _isNumbersShowing;
  List<String> get creations => _creations;
  String? get lastCreationPath => _lastCreationPath;
  double get backgroundOpacity => _backgroundOpacity;

  Future<void> addCreation(String filePath) async{
    _creations.insert(0, filePath);
    _lastCreationPath = filePath;
    await _sharedPrefs.saveCreations(_creations);
    notifyListeners();
  }

  void setSize(int size) {
    this._size = size;
    notifyListeners();
  } 

  Future<void> setGridSize(int newValue) async{
    if (_size != newValue){
      _size = newValue;
      await _sharedPrefs.saveGridSize(newValue);
      notifyListeners();
    }
  }

  Future<void> setShowNumbers(bool newValue) async{
    if (_isNumbersShowing != newValue){
      _isNumbersShowing = newValue;
      await _sharedPrefs.saveShowNumbers(newValue);
      notifyListeners();
    }
  }

  Future<void> setBackgroundOpacity(double newOpacity) async{
    if (_backgroundOpacity != newOpacity){
      _backgroundOpacity = newOpacity;
      await _sharedPrefs.saveOpacity(newOpacity);
      notifyListeners();
    }
  }

  ConfigurationData(this._sharedPrefs){
    _loadPreferences();
  }

  Future<void> _loadPreferences() async {
    _size = await _sharedPrefs.loadSizePreference();
    _isCustomPaletteEnabled = await _sharedPrefs.loadIsCustomPaletteEnabled();
    _isNumbersShowing = await _sharedPrefs.loadIsNumbersShowing();
    _creations = await _sharedPrefs.loadCreations();
    _backgroundOpacity = await _sharedPrefs.loadBackgroundOpacity();

    notifyListeners();
  }

}