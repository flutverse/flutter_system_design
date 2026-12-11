import 'package:flutter/material.dart';

class StateAndDialogsExample extends StatefulWidget {
  const StateAndDialogsExample({super.key});

  @override
  State<StateAndDialogsExample> createState() => _StateAndDialogsExampleState();
}

class _StateAndDialogsExampleState extends State<StateAndDialogsExample> {
  int _count = 0;
  bool _notificationsEnabled = false;
  bool _agreed = false;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Counter: $_count', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 8),
          FilledButton(
            onPressed: () => setState(() => _count++),
            child: const Text('Add one'),
          ),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: const Text('Notifications'),
            value: _notificationsEnabled,
            onChanged: (value) => setState(() => _notificationsEnabled = value),
          ),
          CheckboxListTile(
            contentPadding: EdgeInsets.zero,
            title: const Text('I agree'),
            value: _agreed,
            onChanged: (value) => setState(() => _agreed = value ?? false),
          ),
          OutlinedButton(
            onPressed: () => showDialog<void>(
              context: context,
              builder: (context) => AlertDialog(
                title: const Text('Simple dialog'),
                content: const Text('Dialogs show a short message or ask for a choice.'),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text('Close'),
                  ),
                ],
              ),
            ),
            child: const Text('Show dialog'),
          ),
        ],
      ),
    );
  }
}
