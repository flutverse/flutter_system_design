import 'package:flutter/material.dart';


class DemoChatDrawer extends StatefulWidget {
  const DemoChatDrawer({super.key});
  @override
  State<DemoChatDrawer> createState() => _DemoChatDrawerState();
}

class _DemoChatDrawerState extends State<DemoChatDrawer> {
  final _input = TextEditingController();
  final List<String> _messages = [
    'Hello! Welcome to Demo Software. How can I help?',
  ];
  @override
  void dispose() {
    _input.dispose();
    super.dispose();
  }

  void _send() {
    final text = _input.text.trim();
    if (text.isEmpty) return;
    setState(() {
      _messages.add(text);
      _input.clear();
    });
  }

  @override
  Widget build(BuildContext context) => Drawer(
    width: 350,
    child: SafeArea(
      child: Column(
        children: [
          ListTile(
            title: const Text(
              'Chat',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            leading: const Icon(Icons.forum_outlined),
            trailing: IconButton(
              icon: const Icon(Icons.close),
              onPressed: () => Navigator.pop(context),
            ),
          ),
          const Divider(height: 1),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(14),
              children: [
                for (var i = 0; i < _messages.length; i++)
                  Align(
                    alignment: i.isEven
                        ? Alignment.centerLeft
                        : Alignment.centerRight,
                    child: Container(
                      margin: const EdgeInsets.only(bottom: 10),
                      padding: const EdgeInsets.all(12),
                      constraints: const BoxConstraints(maxWidth: 260),
                      decoration: BoxDecoration(
                        color: i.isEven
                            ? Theme.of(
                                context,
                              ).colorScheme.surfaceContainerHighest
                            : Theme.of(context).colorScheme.primaryContainer,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Text(_messages[i]),
                    ),
                  ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _input,
                    onSubmitted: (_) => _send(),
                    decoration: const InputDecoration(
                      hintText: 'Write a message',
                      border: OutlineInputBorder(),
                      isDense: true,
                    ),
                  ),
                ),
                IconButton(onPressed: _send, icon: const Icon(Icons.send)),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}
