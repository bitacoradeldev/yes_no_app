// Enumeración que define quién envía el mensaje.
enum FromWho { me, hers }

// La clase `Message` representa un mensaje en el chat.
class Message {
  // El texto del mensaje.
  final String text;
  // La URL de la imagen, si existe.
  final String? imageUrl;
  // Define quién envió el mensaje, utilizando la enumeración `FromWho`.
  final FromWho fromWho;

  // Constructor de la clase `Message`.
  Message({
    required this.text,
    this.imageUrl,
    required this.fromWho,
  });
}
