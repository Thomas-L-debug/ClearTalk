// lib/services/conversation_parser.dart
import '../models/message.dart';

List<Message> parseConversation(String rawText) {
  final lines = rawText.trim().split('\n');
  final messages = <Message>[];
  int idCounter = 0;

  final dateRegex = RegExp(r'^\d{1,2}/\d{1,2}/\d{2,4},\s+\d{1,2}:\d{2}');

  String? currentSpeaker;
  final currentContent = StringBuffer();

  for (var line in lines) {
    line = line.trim();
    if (line.isEmpty) continue;

    if (dateRegex.hasMatch(line)) {
      // Sauvegarde le message précédent
      if (currentSpeaker != null && currentContent.isNotEmpty) {
        messages.add(Message(
          id: 'msg_$idCounter',
          speaker: currentSpeaker,
          content: currentContent.toString().trim(),
          timestamp: DateTime.now(),
        ));
        idCounter++;
        currentContent.clear();
      }

      // Nouveau message
      final header = line.replaceFirst(dateRegex, '').trim();
      final cleanHeader = header.startsWith('-') ? header.substring(1).trim() : header;
      final colonIndex = cleanHeader.indexOf(':');

      if (colonIndex != -1) {
        currentSpeaker = cleanHeader.substring(0, colonIndex).trim();
        currentContent.write(cleanHeader.substring(colonIndex + 1).trim());
      } else {
        currentSpeaker = cleanHeader;
      }
    } else if (currentSpeaker != null) {
      currentContent.writeln(line);
    }
  }

  // Dernier message
  if (currentSpeaker != null && currentContent.isNotEmpty) {
    messages.add(Message(
      id: 'msg_$idCounter',
      speaker: currentSpeaker,
      content: currentContent.toString().trim(),
      timestamp: DateTime.now(),
    ));
  }

  return messages;
}