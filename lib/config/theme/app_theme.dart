import 'package:flutter/material.dart';

const Color _customColor = Color(0xFF123456);


final List<Color> _colorThemes = [
  _customColor,
  Colors.blue,
  Colors.teal,
  Colors.green,
  Colors.yellow,
  Colors.orange,
  Colors.pink,

];

class AppTheme {

  final int selectedColor;

  AppTheme({this.selectedColor = 0})
  : assert (selectedColor >= 0 && selectedColor < _colorThemes.length, 'Los colores van del 0 al ${_colorThemes.length -1}');

  ThemeData theme() {
    return ThemeData(
      useMaterial3: true,
      colorSchemeSeed: _colorThemes[selectedColor],);
  }
}