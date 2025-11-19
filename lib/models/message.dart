// lib/models/message.dart
class Message {
  final String id;
  final String speaker;
  final String content;
  final DateTime timestamp;

  Message({
    required this.id,
    required this.speaker,
    required this.content,
    required this.timestamp,
  });
}