import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';

import '../controllers/chat_controller.dart';
import '../providers/chat_provider.dart';
import '../theme/app_colors.dart';

class ChatScreen extends StatelessWidget {
  const ChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.put(ChatController());
    // watch: la pantalla se repinta cuando el provider hace notifyListeners()
    final chat = context.watch<ChatProvider>();

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Chat'),
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: chat.messages.length,
              itemBuilder: (context, index) {
                final m = chat.messages[index];
                final mine = m.sender == 'yo'; // true si lo envié yo

                // Align pone la burbuja a la derecha (mía) o a la izquierda
                return Align(
                  alignment: mine ? Alignment.centerRight : Alignment.centerLeft,
                  child: Container(
                    margin: const EdgeInsets.symmetric(vertical: 4),
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    decoration: BoxDecoration(
                      color: mine ? AppColors.primary : Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: AppColors.border),
                    ),
                    child: Text(
                      m.text,
                      style: TextStyle(color: mine ? Colors.white : AppColors.text),
                    ),
                  ),
                );
              },
            ),
          ),

          // Campo de texto y botón Enviar
          Container(
            color: Colors.white,
            padding: const EdgeInsets.all(8),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: c.textController,
                    onChanged: c.onChanged,
                    decoration: const InputDecoration(
                      hintText: 'Escribe un mensaje',
                      border: OutlineInputBorder(),
                      isDense: true,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                // Obx: el botón se desactiva (onPressed null) si el campo está vacío
                Obx(() => ElevatedButton(
                      onPressed: c.canSend ? () => c.send(chat) : null,
                      child: const Text('Enviar'),
                    )),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
