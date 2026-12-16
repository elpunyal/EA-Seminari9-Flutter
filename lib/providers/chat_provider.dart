import 'package:flutter/foundation.dart';

import '../models/message.dart';

class ChatProvider extends ChangeNotifier {
  // Dejo un mensaje inicial para ver los dos lados del chat
  List<Message> messages = [
    Message(text: 'Hola, qué tal?', sender: 'Ana', date: DateTime.now()),
  ];

  void send(String text, String sender) {
    messages.add(Message(text: text, sender: sender, date: DateTime.now()));
    notifyListeners();
  }
}
