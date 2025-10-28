import 'package:shared_preferences/shared_preferences.dart';

class SharedPreferencesService{

  //strings de las llaves a acceder
  static const String _gridKey = 'gridSize';
  static const String _paletteKey = '_isCustomPaletteEnabled';
  static const String _numberKey = '_isNumbersShowing';
  static const String _creationKey = 'creations_list';
  static const String _opacityKey = 'background_opacity';

  //FUNCIONES DE CARGAR DATOS
  Future<int> loadSizePreference() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getInt(_gridKey) ?? 18;
  }

  Future<bool> loadIsCustomPaletteEnabled () async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_paletteKey) ?? false;
  }

  Future<bool> loadIsNumbersShowing () async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_numberKey) ?? false;
  }

  Future<List<String>> loadCreations() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getStringList(_creationKey) ?? [];
  }

  Future<double> loadBackgroundOpacity() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getDouble(_opacityKey) ?? 0.5;
  }

  //FUNCION DE GUARDAR DATOS

  Future <void> saveOpacity(double opacity) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setDouble(_opacityKey, opacity);
  }

  Future<void> saveCreations(List<String> creations) async{
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_creationKey, creations);
  }

  Future<void> saveGridSize(int newValue) async{
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_gridKey, newValue);
  }

  //funcion para guardar solo el valor si mostrar numeros
  Future<void> saveShowNumbers(bool newValue) async{
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_numberKey, newValue);
  }

  //guardar todo
  Future<void> savePreferences(_gridSize, _customPaletteEnabled, _isNumberShowing) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_gridKey, _gridSize);
    await prefs.setBool(_paletteKey, _customPaletteEnabled);
    await prefs.setBool(_numberKey, _isNumberShowing);
  }
}