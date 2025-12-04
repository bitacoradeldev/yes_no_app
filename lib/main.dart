import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:yes_no_app/config/theme/app_theme.dart';
import 'package:yes_no_app/presentation/providers/chat_provider.dart';
import 'package:yes_no_app/presentation/screens/chat/chat_screen.dart';

// Punto de entrada de la aplicación.
void main() => runApp(const MyApp());

// Widget raíz de la aplicación.
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // MultiProvider envuelve la aplicación para proporcionar múltiples `ChangeNotifierProvider`.
    return MultiProvider(
      providers: [
        // Proveedor para la gestión del estado del chat.
        ChangeNotifierProvider(create: (_) => ChatProvider())
      ],
      // MaterialApp es el widget principal de la aplicación.
      child: MaterialApp(
        title: 'Yes no app',
        // Define el tema de la aplicación utilizando `AppTheme`.
        theme: AppTheme(selectedColor: 4).theme(),
        // Oculta el banner de depuración en la esquina superior derecha.
        debugShowCheckedModeBanner: false,
        // La pantalla principal de la aplicación es `ChatScreen`.
        home: const ChatScreen(),
      ),
    );
  }
}
