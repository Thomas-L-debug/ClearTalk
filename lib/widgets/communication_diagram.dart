// lib/widgets/communication_diagram.dart
import 'package:flutter/material.dart';
import '../models/message.dart';

class CommunicationDiagram extends StatelessWidget {
  final List<Message> messages;

  const CommunicationDiagram({super.key, required this.messages});

  @override
  Widget build(BuildContext context) {
    if (messages.isEmpty) {
      return const Center(child: Text('Aucun message à afficher'));
    }

    final speakers = messages.map((m) => m.speaker).toSet().toList();

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: messages.map((msg) {
          final isLeft = speakers.indexOf(msg.speaker) % 2 == 0;
          final color = isLeft ? Colors.deepPurple : Colors.teal;

          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 10),
            child: Row(
              mainAxisAlignment: isLeft ? MainAxisAlignment.start : MainAxisAlignment.end,
              children: [
                if (isLeft) ...[
                  CircleAvatar(
                    radius: 22,
                    backgroundColor: color,
                    child: Text(msg.speaker.substring(0, 2).toUpperCase(),
                        style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                  ),
                  const SizedBox(width: 12),
                ],
                Flexible(
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: color.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(24),
                      border: Border.all(color: color, width: 2),
                    ),
                    child: Text(
                      msg.content,
                      style: const TextStyle(fontSize: 16),
                    ),
                  ),
                ),
                if (!isLeft) ...[
                  const SizedBox(width: 12),
                  CircleAvatar(
                    radius: 22,
                    backgroundColor: color,
                    child: Text(msg.speaker.substring(0, 2).toUpperCase(),
                        style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                  ),
                ],
              ],
            ),
          );
        }).toList(),
      ),
    );
  }
}