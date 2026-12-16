import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../providers/chat_provider.dart';

class ChatController extends GetxController {
  // .obs para que el Obx se entere cuando cambia el texto (así no uso setState)
  final text = ''.obs;
  // Lo necesito para poder vaciar el campo después de enviar
  final textController = TextEditingController();

  // Solo se puede enviar si hay algo escrito
  bool get canSend => text.value.isNotEmpty;

  void onChanged(String value) => text.value = value;

  void send(ChatProvider chat) {
    if (!canSend) return; // si está vacío no hago nada
    chat.send(text.value, 'yo');
    textController.clear();
    text.value = '';
  }

  @override
  void onClose() {
    textController.dispose();
    super.onClose();
  }
}
