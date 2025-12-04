import 'package:flutter/material.dart';
import 'package:yes_no_app/domain/entities/message.dart';

// `MyMessageBubble` es un widget que muestra un mensaje enviado (por "mí").
class MyMessageBubble extends StatelessWidget {
  // El mensaje que se va a mostrar.
  final Message message;
  // Constructor del widget.
  const MyMessageBubble({super.key, required this.message});

  @override
  Widget build(BuildContext context) {
    // Obtiene el esquema de colores del tema actual.
    final colors = Theme.of(context).colorScheme;
    return Column(
      // Alinea el contenido a la derecha.
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        // Contenedor de la burbuja del mensaje.
        Container(
          decoration: BoxDecoration(
            // Asigna el color primario del tema.
            color: colors.primary,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: Text(
              message.text,
              style: TextStyle(color: Colors.white),
            ),
          ),
        ),
        const SizedBox(
          height: 5,
        ),
      ],
    );
  }
}
