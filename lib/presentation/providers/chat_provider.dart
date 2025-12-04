import 'package:flutter/material.dart';
import 'package:yes_no_app/config/helpers/get_yes_no_answer.dart';
import 'package:yes_no_app/domain/entities/message.dart';

// `ChatProvider` gestiona el estado del chat, incluyendo la lista de mensajes y el scroll.
class ChatProvider extends ChangeNotifier {
  // Controlador para el `ListView` del chat, permite gestionar el desplazamiento.
  final chatScrollController = ScrollController();
  // Instancia de `GetYesNoAnswer` para obtener respuestas de la API.
  final getYesNoAnswer = GetYesNoAnswer();

  // Lista de mensajes en el chat.
  List<Message> messageList = [
    Message(text: 'Hola amor!', fromWho: FromWho.me),
    Message(text: 'Ya regresaste del trabajo?', fromWho: FromWho.me),
  ];

  // Método para enviar un mensaje.
  Future<void> sendMessage(String text) async {
    // Si el mensaje está vacío, no hace nada.
    if (text.isEmpty) return;
    // Crea un nuevo mensaje enviado por "mí".
    final newMessage = Message(text: text, fromWho: FromWho.me);
    messageList.add(newMessage);

    // Si el mensaje termina con un signo de interrogación, obtiene una respuesta de "ella".
    if (text.endsWith('?')) {
      herReply();
    }

    // Notifica a los `listeners` (widgets) que el estado ha cambiado.
    notifyListeners();
    // Mueve el scroll al final de la lista.
    moveScrollToBottom();
  }

  // Método para obtener una respuesta de "ella".
  Future<void> herReply() async {
    // Obtiene un mensaje de la API.
    final herMessage = await getYesNoAnswer.getAnswer();
    // Añade el mensaje a la lista.
    messageList.add(herMessage);
    // Notifica a los `listeners` que el estado ha cambiado.
    notifyListeners();
    // Mueve el scroll al final de la lista.
    moveScrollToBottom();
  }

  // Método para mover el scroll al final del `ListView`.
  Future<void> moveScrollToBottom() async {
    // Espera un momento para que el `ListView` se actualice.
    await Future.delayed(const Duration(milliseconds: 100));

    // Anima el scroll hasta el final.
    chatScrollController.animateTo(
      chatScrollController.position.maxScrollExtent,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOut,
    );
  }
}
