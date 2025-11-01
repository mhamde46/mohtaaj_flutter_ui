
import 'package:flutter/material.dart';

class ChatThreadScreen extends StatefulWidget {
  final String threadId;
  const ChatThreadScreen({super.key, required this.threadId});
  @override
  State<ChatThreadScreen> createState() => _ChatThreadScreenState();
}

class _ChatThreadScreenState extends State<ChatThreadScreen> {
  final _controller = TextEditingController();
  final _messages = <String>[];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('محادثة')),
      body: Column(children: [
        Expanded(child: ListView.builder(padding: const EdgeInsets.all(12), reverse: true, itemCount: _messages.length, itemBuilder: (_, i) {
          final msg = _messages[_messages.length - 1 - i];
          final isMine = i.isEven;
          return Align(alignment: isMine ? Alignment.centerLeft : Alignment.centerRight, child: DecoratedBox(decoration: BoxDecoration(color: isMine ? Theme.of(context).colorScheme.surfaceVariant : Theme.of(context).colorScheme.primaryContainer, borderRadius: BorderRadius.circular(16)), child: Padding(padding: const EdgeInsets.all(12), child: Text(msg))));
        })),
        Padding(padding: const EdgeInsets.all(12), child: Row(children: [Expanded(child: TextField(controller: _controller, decoration: const InputDecoration(hintText: 'اكتب رسالة…'))), const SizedBox(width:8), IconButton(onPressed: () { if (_controller.text.trim().isEmpty) return; setState(() => _messages.add(_controller.text.trim())); _controller.clear(); }, icon: const Icon(Icons.send))]))
      ]),
    );
  }
}
