import 'package:flutter/material.dart';
import 'models/message.dart';
import 'services/conversation_parser.dart';
import 'widgets/communication_diagram.dart';

void main() => runApp(const ClearTalkApp());

class ClearTalkApp extends StatelessWidget {
  const ClearTalkApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ClearTalk',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: Colors.deepPurple, useMaterial3: true),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _controller = TextEditingController();
  List<Message> messages = [];

  void _analyze() {
    final parsed = parseConversation(_controller.text);
    setState(() => messages = parsed);
    if (parsed.isNotEmpty) {
      Navigator.of(context).push(
        MaterialPageRoute(builder: (_) => DiagramScreen(messages: parsed)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepPurple,
        title: const Text('ClearTalk', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const Text('Analyse visuelle de conversations', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold), textAlign: TextAlign.center),
            const SizedBox(height: 30),
            TextField(
              controller: _controller,
              minLines: 8,
              maxLines: 15,
              decoration: InputDecoration(
                hintText: 'Colle ici ta conversation WhatsApp, SMS, etc.',
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
                filled: true,
              ),
            ),
            const SizedBox(height: 30),
            ElevatedButton.icon(
              onPressed: _analyze,
              icon: const Icon(Icons.auto_awesome),
              label: const Text('Analyser la conversation', style: TextStyle(fontSize: 18)),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepPurple,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 18),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class DiagramScreen extends StatelessWidget {
  final List<Message> messages;
  const DiagramScreen({super.key, required this.messages});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Diagramme de communication')),
      body: CommunicationDiagram(messages: messages),
    );
  }
}