import 'package:flutter/material.dart';
import 'package:yes_no_app/domain/entities/message.dart';

// `HerMessageBubble` es un widget que muestra un mensaje recibido (de "ella").
class HerMessageBubble extends StatelessWidget {
  // El mensaje que se va a mostrar.
  final Message message;

  // Constructor del widget.
  const HerMessageBubble({super.key, required this.message});

  @override
  Widget build(BuildContext context) {
    // Obtiene el esquema de colores del tema actual.
    final colors = Theme.of(context).colorScheme;
    return Column(
      // Alinea el contenido a la izquierda.
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Contenedor de la burbuja del mensaje.
        Container(
          decoration: BoxDecoration(
            // Asigna el color secundario del tema.
            color: colors.secondary,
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
        const SizedBox(height: 5),
        // Muestra la imagen o GIF, si existe.
        _ImageBubble(imageUrl: message.imageUrl!),
        const SizedBox(height: 10),
      ],
    );
  }
}

// `_ImageBubble` es un widget que muestra una imagen con un indicador de carga.
class _ImageBubble extends StatelessWidget {
  // La URL de la imagen a mostrar.
  final String imageUrl;

  // Constructor del widget.
  const _ImageBubble({required this.imageUrl});

  @override
  Widget build(BuildContext context) {
    // Obtiene el tamaño de la pantalla.
    final size = MediaQuery.of(context).size;
    return ClipRRect(
      // Redondea las esquinas de la imagen.
      borderRadius: BorderRadius.circular(20),
      // `Image.network` carga una imagen desde una URL.
      child: Image.network(
        imageUrl,
        width: size.width * 0.7,
        height: 150,
        fit: BoxFit.cover,
        // `loadingBuilder` muestra un widget mientras la imagen se está cargando.
        loadingBuilder: (context, child, loadingProgress) {
          if (loadingProgress == null) return child;

          return Container(
            width: size.width * 0.7,
            height: 150,
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            child: const Center(
              child: Text(
                'loading...',
                textAlign: TextAlign.center,
              ),
            ),
          );
        },
      ),
    );
  }
}
