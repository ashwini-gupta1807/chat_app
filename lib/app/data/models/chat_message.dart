class ChatMessage {
  final String id;
  final String content;
  final MessageType type;
  final DateTime timeStamp;

  ChatMessage({
    required this.id,
    required this.content,
    required this.type,
    required this.timeStamp,
  });
}

enum MessageType { text, image, video, file }
