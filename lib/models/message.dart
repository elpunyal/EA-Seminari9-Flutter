class Message {
  final String text;
  final String sender; // 'yo' para mensajes propios
  final DateTime date;

  Message({
    required this.text,
    required this.sender,
    required this.date,
  });

  factory Message.fromJson(Map<String, dynamic> json) {
    return Message(
      text: json['text'] as String? ?? '',
      sender: json['sender'] as String? ?? '',
      date: DateTime.parse(json['date'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'text': text,
      'sender': sender,
      'date': date.toIso8601String(),
    };
  }
}
