import 'package:flutter/material.dart';

// `MessageFieldBox` es un widget que representa el campo de entrada de texto.
class MessageFieldBox extends StatelessWidget {
  // `onValue` es un `callback` que se llama cuando se envía un mensaje.
  final ValueChanged<String> onValue;

  // Constructor del widget.
  const MessageFieldBox({super.key, required this.onValue});

  @override
  Widget build(BuildContext context) {
    // Controlador para gestionar el texto del campo de entrada.
    final textController = TextEditingController();
    // `FocusNode` para gestionar el foco del campo de entrada.
    final focusNode = FocusNode();

    // Define el borde del campo de entrada.
    final outlineInputBorder = UnderlineInputBorder(
      borderSide: BorderSide(color: Colors.transparent),
      borderRadius: BorderRadius.circular(50),
    );

    // Define la decoración del campo de entrada.
    final inputDecoration = InputDecoration(
      hintText: 'End your message with a "?"',
      enabledBorder: outlineInputBorder,
      focusedBorder: outlineInputBorder,
      filled: true,
      // Icono de enviar que, al ser presionado, envía el mensaje.
      suffixIcon: IconButton(
        icon: const Icon(Icons.send_outlined),
        onPressed: () {
          final textValue = textController.value.text;
          textController.clear();
          onValue(textValue);
        },
      ),
    );

    // `TextFormField` es el widget que permite la entrada de texto.
    return TextFormField(
      // Quita el foco del campo de texto cuando se toca fuera de él.
      onTapOutside: (event) {
        focusNode.unfocus();
      },
      focusNode: focusNode,
      controller: textController,
      decoration: inputDecoration,
      // Se ejecuta cuando se envía el formulario (ej. al presionar "Enter").
      onFieldSubmitted: (value) {
        onValue(value);
        textController.clear();
        focusNode.requestFocus();
      },
    );
  }
}
