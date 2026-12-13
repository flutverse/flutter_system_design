import 'package:flutter/material.dart';

class Helps extends StatefulWidget {
  const Helps({super.key});

  @override
  State<Helps> createState() => _HelpsState();
}

class _HelpsState extends State<Helps> {
  @override
  Widget build(BuildContext context) {
    return Text(
      'Helps Page Content',
      style: Theme.of(context).textTheme.headlineMedium,
    );
  }
}
