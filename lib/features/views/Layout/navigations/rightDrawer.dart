import 'package:flutter/material.dart';

class AppRightDrawer extends StatefulWidget {
  const AppRightDrawer({super.key});
  @override
  State<AppRightDrawer> createState() => _AppRightDrawerState();
}
class _AppRightDrawerState extends State<AppRightDrawer> {
  final _controller = TextEditingController();
  final List<String> _messages = ['Hello! How can I help you today?'];
  @override
  void dispose() { _controller.dispose(); super.dispose(); }

  void _send() {
    final value = _controller.text.trim();
    if (value.isEmpty) return;
    setState(() { _messages.add(value); _controller.clear(); });
  }

  @override
  Widget build(BuildContext context) => Drawer(
    width: 340,
    child: SafeArea(child: Column(children: [
      ListTile(leading: const Icon(Icons.forum_outlined), title: const Text('Chat assistant', style: TextStyle(fontWeight: FontWeight.bold)),
        trailing: IconButton(icon: const Icon(Icons.close), onPressed: () => Navigator.pop(context))),
      const Divider(height: 1),
      Expanded(child: ListView(padding: const EdgeInsets.all(16), children: [
        for (var i = 0; i < _messages.length; i++) Align(
          alignment: i.isEven ? Alignment.centerLeft : Alignment.centerRight,
          child: Container(margin: const EdgeInsets.only(bottom: 10), padding: const EdgeInsets.all(12),
            constraints: const BoxConstraints(maxWidth: 250),
            decoration: BoxDecoration(color: i.isEven ? Theme.of(context).colorScheme.surfaceContainerHighest : Theme.of(context).colorScheme.primaryContainer,
              borderRadius: BorderRadius.circular(14)),
            child: Text(_messages[i])),
        ),
      ])),
      Padding(padding: const EdgeInsets.all(12), child: Row(children: [
        Expanded(child: TextField(controller: _controller, onSubmitted: (_) => _send(),
          decoration: const InputDecoration(hintText: 'Write a message', border: OutlineInputBorder(), isDense: true))),
        IconButton(onPressed: _send, icon: const Icon(Icons.send)),
      ])),
    ])),
  );
}
