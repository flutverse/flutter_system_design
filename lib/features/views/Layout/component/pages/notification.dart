import 'package:flutter/material.dart';

class NotificationPage extends StatelessWidget {
  const NotificationPage({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Notifications')),
    body: ListView(
      padding: const EdgeInsets.all(16),
      children: const [
        Card(
          child: ListTile(
            leading: Icon(Icons.notifications_outlined),
            title: Text('Welcome'),
            subtitle: Text('Your Demo Software workspace is ready.'),
          ),
        ),
        Card(
          child: ListTile(
            leading: Icon(Icons.info_outline),
            title: Text('No new updates'),
            subtitle: Text('You are all caught up.'),
          ),
        ),
      ],
    ),
  );
}
