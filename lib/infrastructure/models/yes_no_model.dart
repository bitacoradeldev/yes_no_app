import 'package:yes_no_app/domain/entities/message.dart';

// La clase `YesNoModel` representa la respuesta de la API `yes-no-wtf`.
class YesNoModel {
  // La respuesta de la API, que puede ser "yes", "no" o "maybe".
  final String answer;
  // Indica si la respuesta fue forzada.
  final bool forced;
  // La URL de la imagen o GIF asociado.
  final String image;

  // Constructor de la clase `YesNoModel`.
  YesNoModel({
    required this.answer,
    required this.forced,
    required this.image,
  });

  // Constructor `factory` que crea una instancia de `YesNoModel` a partir de un mapa JSON.
  factory YesNoModel.fromJsonMap(Map<String, dynamic> json) => YesNoModel(
        answer: json["answer"],
        forced: json["forced"],
        image: json["image"],
      );

  // Método que convierte la instancia de `YesNoModel` a un mapa JSON.
  Map<String, dynamic> toJson() => {
        "answer": answer,
        "forced": forced,
        "image": image,
      };

  // Método que convierte una instancia de `YesNoModel` a una entidad `Message`.
  Message toMessageEntity() => Message(
        // Traduce la respuesta a "Sí" o "No".
        text: answer == 'yes' ? 'Sí' : 'No',
        // El mensaje es siempre de "ella".
        fromWho: FromWho.hers,
        // Asigna la URL de la imagen.
        imageUrl: image,
      );
}
