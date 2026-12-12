import 'package:flutter/material.dart';

import 'responsive_boot_theme.dart';

class ShowcaseHomePage extends StatefulWidget {
  final ThemeController controller;

  const ShowcaseHomePage({super.key, required this.controller});
 
  @override
  State<ShowcaseHomePage> createState() => _ShowcaseHomePageState();
}

class _ShowcaseHomePageState extends State<ShowcaseHomePage> {
  final TextEditingController _emailController = TextEditingController();
  String? _emailError;
  bool _isSubmitting = false;
  double _progressValue = 0.65;

  final List<Map<String, dynamic>> _paletteOptions = [
    {'name': 'Blue', 'color': BootColors.primary},
    {'name': 'Teal', 'color': BootColors.teal},
    {'name': 'Indigo', 'color': BootColors.indigo},
    {'name': 'Emerald', 'color': BootColors.emerald},
    {'name': 'Rose', 'color': BootColors.rose},
    {'name': 'Purple', 'color': BootColors.royalPurple},
  ];

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  Future<void> _handleFormSubmit() async {
    final value = _emailController.text.trim();
    if (value.isEmpty || !value.contains('@')) {
      setState(() {
        _emailError = 'Please enter a valid email address.';
      });
      return;
    }

    setState(() {
      _emailError = null;
      _isSubmitting = true;
    });

    await Future<void>.delayed(const Duration(milliseconds: 900));

    if (!mounted) return;
    setState(() {
      _isSubmitting = false;
      _progressValue = 1.0;
    });

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text('Subscribed $value successfully!')));
  }

  void _openDemoModal(BuildContext context) {
    BootModal.show<void>(
      context: context,
      title: 'Bootstrap Modal in Flutter',
      body: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          BootText.lead(
            'Current screen tier: ${context.screen.currentTier.toUpperCase()}',
          ),
          BootSpace.gap2,
          BootText.muted(
            'Screen width: ${context.screen.width.toStringAsFixed(0)}px | '
            'Dark mode: ${context.isDarkMode ? "ON" : "OFF"}',
          ),
        ],
      ),
      actions: [
        BootButton.secondary(
          'Close',
          onPressed: () => Navigator.of(context).pop(),
        ),
        BootButton.primary(
          'Confirm',
          onPressed: () => Navigator.of(context).pop(),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final screen = context.screen;

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            const Flexible(
              child: Text('FlutterBootTheme', overflow: TextOverflow.ellipsis),
            ),
            BootSpace.gap2,
            BootBadge(
              screen.currentTier.toUpperCase(),
              pill: true,
              variant: BootVariant.primary,
            ),
          ],
        ),
        actions: [
          ThemeToggleButton(controller: widget.controller),
          BootSpace.gap1,
        ],
      ),
      body: SingleChildScrollView(
        child: BootContainer(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              BootSpace.gap4,

              // Hero / Breakpoint Status Banner
              BootText.h2(
                'Bootstrap + Material 3 System',
                color: context.colors.onSurface,
              ),
              BootSpace.gap1,
              BootText.lead(
                'Resize the window or rotate the device to see context.screen.sm, md, lg and the 12-column grid adapt.',
              ),
              BootSpace.gap3,

              // Breakpoint Flags Row using context.screen
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  BootBadge(
                    'sm (>=576): ${screen.sm ? "YES" : "NO"}',
                    variant: screen.sm
                        ? BootVariant.success
                        : BootVariant.secondary,
                  ),
                  BootBadge(
                    'md (>=768): ${screen.md ? "YES" : "NO"}',
                    variant: screen.md
                        ? BootVariant.success
                        : BootVariant.secondary,
                  ),
                  BootBadge(
                    'lg (>=992): ${screen.lg ? "YES" : "NO"}',
                    variant: screen.lg
                        ? BootVariant.success
                        : BootVariant.secondary,
                  ),
                  BootBadge(
                    'xl (>=1200): ${screen.xl ? "YES" : "NO"}',
                    variant: screen.xl
                        ? BootVariant.success
                        : BootVariant.secondary,
                  ),
                ],
              ),
              BootSpace.gap4,

              // Theme Brand Color Switcher Card
              BootCard(
                header: Wrap(
                  alignment: WrapAlignment.spaceBetween,
                  runSpacing: 8,
                  children: [
                    BootText.h6('Live Theme Brand Color'),
                    BootBadge(
                      context.isDarkMode ? 'Dark Mode' : 'Light Mode',
                      variant: BootVariant.info,
                    ),
                  ],
                ),
                body: Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: _paletteOptions.map((item) {
                    final Color color = item['color'] as Color;
                    final String name = item['name'] as String;
                    final bool isSelected =
                        widget.controller.primaryColor == color;

                    return ChoiceChip(
                      label: Text(name),
                      selected: isSelected,
                      avatar: CircleAvatar(backgroundColor: color, radius: 8),
                      onSelected: (_) =>
                          widget.controller.setPrimaryColor(color),
                    );
                  }).toList(),
                ),
              ),
              BootSpace.gap4,

              // 12-Column Responsive Grid (BootRow + BootCol)
              BootText.h4('Responsive 12-Column Grid'),
              BootSpace.gap2,
              BootRow(
                gutter: context.responsive<double>(xs: 12, md: 16, lg: 24),
                children: [
                  BootCol(
                    xs: 12,
                    md: 6,
                    lg: 4,
                    child: BootCard(
                      shadow: true,
                      header: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          BootText.h6('Buttons & Sizes'),
                          BootBadge(
                            'New',
                            variant: BootVariant.success,
                            pill: true,
                          ),
                        ],
                      ),
                      body: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            crossAxisAlignment: WrapCrossAlignment.center,
                            children: [
                              BootButton.primary(
                                'Large LG',
                                size: BootSize.lg,
                                onPressed: () => _openDemoModal(context),
                              ),
                              BootButton.success(
                                'Medium MD',
                                size: BootSize.md,
                                onPressed: () {},
                              ),
                              BootButton.danger(
                                'Small SM',
                                size: BootSize.sm,
                                isOutline: true,
                                onPressed: () {},
                              ),
                            ],
                          ),
                          BootSpace.gap3,
                          BootButton.primary(
                            'Block Button + Modal',
                            isBlock: true,
                            icon: Icons.open_in_new,
                            onPressed: () => _openDemoModal(context),
                          ),
                        ],
                      ),
                      footer: BootText.muted('Uses BootButton & BootSize'),
                    ),
                  ),
                  BootCol(
                    xs: 12,
                    md: 6,
                    lg: 4,
                    child: BootCard(
                      shadow: true,
                      header: BootText.h6('Alerts & Progress'),
                      body: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          BootAlert.success(
                            'Theme and Bootstrap utilities are synced.',
                            dismissible: true,
                          ),
                          BootSpace.gap2,
                          BootAlert.warning(
                            'Check responsive layout on narrow screens.',
                          ),
                          BootSpace.gap3,
                          BootProgress(
                            value: _progressValue,
                            variant: BootVariant.primary,
                            showLabel: true,
                          ),
                          BootSpace.gap3,
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const BootSpinner(size: BootSize.sm),
                              BootButton.secondary(
                                'Reset Progress',
                                size: BootSize.sm,
                                isOutline: true,
                                onPressed: () =>
                                    setState(() => _progressValue = 0.4),
                              ),
                            ],
                          ),
                        ],
                      ),
                      footer: BootText.muted('Auto-adapts to Dark Mode'),
                    ),
                  ),
                  BootCol(
                    xs: 12,
                    md: 12,
                    lg: 4,
                    child: BootCard(
                      shadow: true,
                      header: BootText.h6('Form & Validation'),
                      body: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          BootInput(
                            label: 'Email Address',
                            placeholder: 'name@example.com',
                            helperText: 'We will never share your email.',
                            errorText: _emailError,
                            controller: _emailController,
                            keyboardType: TextInputType.emailAddress,
                            prefixIcon: const Icon(Icons.email_outlined),
                            onChanged: (_) {
                              if (_emailError != null) {
                                setState(() => _emailError = null);
                              }
                            },
                          ),
                          BootSpace.gap3,
                          BootButton.primary(
                            _isSubmitting ? 'Submitting...' : 'Submit Form',
                            isBlock: true,
                            isLoading: _isSubmitting,
                            onPressed: _handleFormSubmit,
                          ),
                        ],
                      ),
                      footer: BootText.muted('Uses BootInput'),
                    ),
                  ),
                ],
              ),

              BootSpace.gap4,

              // Spacing Extension Demo (.p(3), .px(2), .py(1))
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: context.brandColors.subtleBg,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: context.brandColors.cardBorder),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    BootText.h6('Spacing Extension Demo'),
                    BootSpace.gap1,
                    BootText.muted(
                      'This box uses widget spacing extensions and adapts cleanly across light and dark themes.',
                    ),
                  ],
                ),
              ).p(3),

              BootSpace.gap5,
            ],
          ),
        ),
      ),
    );
  }
}
