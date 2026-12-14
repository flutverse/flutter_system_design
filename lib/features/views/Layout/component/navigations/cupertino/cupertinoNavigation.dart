import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart' show BottomNavigationBarItem;
import '../../../../../models/navigationCatalog.dart';

class DemoCupertinoTabBar extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onSelected;
  const DemoCupertinoTabBar({
    super.key,
    required this.selectedIndex,
    required this.onSelected,
  });
  static const icons = [
    CupertinoIcons.house,
    CupertinoIcons.square_grid_2x2,
    CupertinoIcons.chart_bar,
    CupertinoIcons.folder,
    CupertinoIcons.square_stack_3d_up,
  ];
  static const activeIcons = [
    CupertinoIcons.house_fill,
    CupertinoIcons.square_grid_2x2_fill,
    CupertinoIcons.chart_bar_fill,
    CupertinoIcons.folder_fill,
    CupertinoIcons.square_stack_3d_up_fill,
  ];
  @override
  Widget build(BuildContext context) => CupertinoTabBar(
    currentIndex: selectedIndex,
    onTap: onSelected,
    items: [
      for (var i = 0; i < appTabItems.length; i++)
        BottomNavigationBarItem(
          icon: Icon(icons[i]),
          activeIcon: Icon(activeIcons[i]),
          label: appTabItems[i].label,
        ),
    ],
  );
}

class DemoCupertinoChat extends StatefulWidget {
  const DemoCupertinoChat({super.key});
  @override
  State<DemoCupertinoChat> createState() => _DemoCupertinoChatState();
}

class _DemoCupertinoChatState extends State<DemoCupertinoChat> {
  final _input = TextEditingController();
  final List<String> _messages = ['Hello! How can I help you?'];
  @override
  void dispose() {
    _input.dispose();
    super.dispose();
  }

  void _send() {
    final value = _input.text.trim();
    if (value.isEmpty) return;
    setState(() {
      _messages.add(value);
      _input.clear();
    });
  }

  @override
  Widget build(BuildContext context) => CupertinoPageScaffold(
    navigationBar: CupertinoNavigationBar(
      middle: const Text('Chat'),
      trailing: CupertinoButton(
        padding: EdgeInsets.zero,
        onPressed: () => Navigator.pop(context),
        child: const Icon(CupertinoIcons.xmark),
      ),
    ),
    child: SafeArea(
      child: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                for (var i = 0; i < _messages.length; i++)
                  Align(
                    alignment: i.isEven
                        ? Alignment.centerLeft
                        : Alignment.centerRight,
                    child: Container(
                      margin: const EdgeInsets.only(bottom: 10),
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: CupertinoColors.secondarySystemBackground
                            .resolveFrom(context),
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
                  child: CupertinoTextField(
                    controller: _input,
                    placeholder: 'Write a message',
                    onSubmitted: (_) => _send(),
                  ),
                ),
                CupertinoButton(
                  onPressed: _send,
                  child: const Icon(CupertinoIcons.paperplane_fill),
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}

class DemoCupertinoPageList extends StatelessWidget {
  const DemoCupertinoPageList({super.key});

  @override
  Widget build(BuildContext context) => ListView(
    padding: const EdgeInsets.all(12),
    children: [
      for (final page in appPageItems)
        CupertinoButton(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
          onPressed: () =>
              Navigator.of(context, rootNavigator: true).pushNamed(page.route),
          child: Row(
            children: [
              Icon(_pageIcon(page.label)),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  page.label,
                  style: TextStyle(
                    color: CupertinoColors.label.resolveFrom(context),
                  ),
                ),
              ),
              const Icon(CupertinoIcons.chevron_right, size: 16),
            ],
          ),
        ),
    ],
  );

  IconData _pageIcon(String label) {
    switch (label) {
      case 'Profile':
        return CupertinoIcons.person;
      case 'Notifications':
        return CupertinoIcons.bell;
      case 'Settings':
        return CupertinoIcons.gear;
      case 'About':
        return CupertinoIcons.info;
      case 'Contact':
        return CupertinoIcons.mail;
      case 'Help':
        return CupertinoIcons.question_circle;
      case 'Privacy Policy':
        return CupertinoIcons.lock;
      default:
        return CupertinoIcons.doc_text;
    }
  }
}
