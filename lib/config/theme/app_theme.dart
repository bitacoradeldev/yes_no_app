import 'package:flutter/material.dart';

// Define un color personalizado para ser utilizado en el tema.
const Color _customColor = Color(0xFF123456);

// Lista de temas de colores predefinidos.
final List<Color> _colorThemes = [
  _customColor,
  Colors.blue,
  Colors.teal,
  Colors.green,
  Colors.yellow,
  Colors.orange,
  Colors.pink,
];

// La clase `AppTheme` se encarga de gestionar el tema de la aplicación.
class AppTheme {
  // El índice del color seleccionado en la lista `_colorThemes`.
  final int selectedColor;

  // Constructor de la clase `AppTheme`.
  // Requiere un `selectedColor` y asegura que esté dentro del rango válido.
  AppTheme({this.selectedColor = 0})
      : assert(selectedColor >= 0 && selectedColor < _colorThemes.length,
            'Los colores van del 0 al ${_colorThemes.length - 1}');

  // Método que devuelve un `ThemeData` configurado con el color seleccionado.
  ThemeData theme() {
    return ThemeData(
      // Habilita el uso de Material Design 3.
      useMaterial3: true,
      // Define el color principal de la aplicación.
      colorSchemeSeed: _colorThemes[selectedColor],
    );
  }
}
