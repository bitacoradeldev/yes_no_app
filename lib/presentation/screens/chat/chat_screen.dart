import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:yes_no_app/domain/entities/message.dart';
import 'package:yes_no_app/presentation/providers/chat_provider.dart';
import 'package:yes_no_app/presentation/widgets/chat/her_message_bubble.dart';
import 'package:yes_no_app/presentation/widgets/chat/my_message_bubble.dart';
import 'package:yes_no_app/presentation/widgets/shared/message_field_box.dart';

// `ChatScreen` es el widget principal de la pantalla de chat.
class ChatScreen extends StatelessWidget {
  const ChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // `AppBar` de la pantalla.
      appBar: AppBar(
        // Añade un `CircleAvatar` con una imagen de perfil.
        leading: Padding(
          padding: EdgeInsets.all(4.0),
          child: CircleAvatar(
            backgroundImage: NetworkImage(
              'https://i.pinimg.com/736x/8b/0b/3e/8b0b3e1c94de10639154834a22ce266d.jpg',
            ),
          ),
        ),
        // Título de la `AppBar`.
        title: const Text('Lana Rhoades 😍👌🏻'),
        centerTitle: false,
      ),
      // El cuerpo de la pantalla es `_ChatView`.
      body: _ChatView(),
    );
  }
}

// `_ChatView` es un widget que construye la vista del chat.
class _ChatView extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // Obtiene una instancia de `ChatProvider` para acceder al estado del chat.
    final chatProvider = context.watch<ChatProvider>();

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: Column(
          children: [
            // `Expanded` permite que el `ListView` ocupe todo el espacio disponible.
            Expanded(
              // `ListView.builder` construye la lista de mensajes de manera eficiente.
              child: ListView.builder(
                // Asigna el `ScrollController` para gestionar el desplazamiento.
                controller: chatProvider.chatScrollController,
                // El número de mensajes en la lista.
                itemCount: chatProvider.messageList.length,
                // `itemBuilder` construye cada elemento de la lista.
                itemBuilder: (context, index) {
                  final message = chatProvider.messageList[index];
                  // Decide qué `MessageBubble` usar según quién envió el mensaje.
                  return (message.fromWho == FromWho.hers)
                      ? HerMessageBubble(message: message)
                      : MyMessageBubble(message: message);
                },
              ),
            ),
            // `MessageFieldBox` es el campo de entrada de texto para enviar mensajes.
            MessageFieldBox(
              // `onValue` es un `callback` que se ejecuta al enviar un mensaje.
              onValue: chatProvider.sendMessage,
            ),
          ],
        ),
      ),
    );
  }
}
