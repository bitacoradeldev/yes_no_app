import 'package:dio/dio.dart';
import 'package:yes_no_app/domain/entities/message.dart';
import 'package:yes_no_app/infrastructure/models/yes_no_model.dart';

// La clase `GetYesNoAnswer` se encarga de obtener una respuesta de la API `yes-no-wtf`.
class GetYesNoAnswer {
  // Crea una instancia de `Dio` para realizar peticiones HTTP.
  final _dio = Dio();

  // Método asíncrono que devuelve un objeto `Message` con la respuesta de la API.
  Future<Message> getAnswer() async {
    // Realiza una petición GET a la API.
    final response = await _dio.get('https://yes-no-wtf.vercel.app/api');

    // Convierte la respuesta JSON en un objeto `YesNoModel`.
    final yesNoModel = YesNoModel.fromJsonMap(response.data);

    // Convierte el `YesNoModel` en una entidad `Message`.
    return yesNoModel.toMessageEntity();
  }
}
