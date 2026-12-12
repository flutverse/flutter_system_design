import 'package:flutter/material.dart';
import 'package:flutterui/app/app_logo.dart';

class InformationPage extends StatelessWidget {
  const InformationPage({
    super.key,
    required this.title,
    required this.icon,
    required this.introduction,
    required this.sections,
  });

  final String title;
  final IconData icon;
  final String introduction;
  final List<InformationSection> sections;

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: <Widget>[
            const AppLogoMark(size: 32),
            const SizedBox(width: 12),
            Flexible(child: Text(title)),
          ],
        ),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 800),
          child: ListView(
            padding: const EdgeInsets.all(24),
            children: <Widget>[
              Icon(icon, size: 48, color: scheme.primary),
              const SizedBox(height: 16),
              Text(
                introduction,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 24),
              for (final InformationSection section in sections)
                Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(
                          section.title,
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        const SizedBox(height: 8),
                        Text(section.body),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class InformationSection {
  const InformationSection({required this.title, required this.body});

  final String title;
  final String body;
}
