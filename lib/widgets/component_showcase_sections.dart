import 'package:flutter/material.dart';
import '../theme/flutter_boot_theme.dart';

class TypographySection extends StatelessWidget {
  const TypographySection({super.key});

  @override
  Widget build(BuildContext context) {
    return BootCard(
      header: BootText.h5('1. Typography (BootText & String Extensions)'),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          BootText.h1('Heading 1 — BootText.h1'),
          'Heading 2 — String.h2 Extension'.h2,
          BootText.h3('Heading 3 — BootText.h3'),
          'Heading 4 — String.h4 Extension'.h4,
          BootText.h5('Heading 5 — BootText.h5'),
          'Heading 6 — String.h6 Extension'.h6,
          BootSpace.gap2,
          'This is a lead paragraph using .lead extension for standout intros.'
              .lead,
          BootSpace.gap1,
          'This is muted helper text using .textMuted extension.'.textMuted,
        ],
      ),
    );
  }
}

class ButtonsAndBadgesSection extends StatefulWidget {
  const ButtonsAndBadgesSection({super.key});

  @override
  State<ButtonsAndBadgesSection> createState() =>
      _ButtonsAndBadgesSectionState();
}

class _ButtonsAndBadgesSectionState extends State<ButtonsAndBadgesSection> {
  bool _saving = false;

  void _simulateSave() {
    setState(() => _saving = true);
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) setState(() => _saving = false);
    });
  }

  @override
  Widget build(BuildContext context) {
    return BootCard(
      header: BootText.h5('2. Buttons, Modifiers & Badges'),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Solid Variants:',
              style: TextStyle(fontWeight: FontWeight.w600)),
          BootSpace.gap2,
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              BootButton.primary('Primary', onPressed: () {}),
              BootButton.secondary('Secondary', onPressed: () {}),
              BootButton.success('Success', onPressed: () {}),
              BootButton.danger('Danger', onPressed: () {}),
              BootButton.warning('Warning', onPressed: () {}),
            ],
          ),
          BootSpace.gap3,
          const Text('Chainable Modifiers (.outline, .pill, .sm, .lg, .block):',
              style: TextStyle(fontWeight: FontWeight.w600)),
          BootSpace.gap2,
          Wrap(
            spacing: 8,
            runSpacing: 8,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              BootButton.primary('Outline', onPressed: () {}).outline,
              BootButton.success('Pill Button', onPressed: () {}).pill,
              BootButton.danger('Small', onPressed: () {}).sm,
              BootButton.primary('Large Pill', onPressed: () {}).lg.pill,
              BootButton.primary(
                _saving ? 'Saving...' : 'Click to Load',
                icon: Icons.save_outlined,
                isLoading: _saving,
                onPressed: _simulateSave,
              ),
            ],
          ),
          BootSpace.gap2,
          BootButton.primary('Full-Width Block Button (.block)',
                  onPressed: () {})
              .block,
          const Divider().py(3),
          const Text('Badges:', style: TextStyle(fontWeight: FontWeight.w600)),
          BootSpace.gap2,
          const Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              BootBadge('Primary', variant: BootVariant.primary),
              BootBadge('Success', variant: BootVariant.success),
              BootBadge('Danger', variant: BootVariant.danger),
              BootBadge.pill('99+ Pill', variant: BootVariant.warning),
              BootBadge.pill('Info Pill', variant: BootVariant.info),
            ],
          ),
        ],
      ),
    );
  }
}

class AlertsAndFeedbackSection extends StatelessWidget {
  const AlertsAndFeedbackSection({super.key});

  @override
  Widget build(BuildContext context) {
    return BootCard(
      header: BootText.h5('3. Alerts, Progress Bars, Spinners & Modals'),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          BootAlert.success(
            'Your workspace settings have been synced across all devices.',
            title: 'Sync Complete!',
            dismissible: true,
          ),
          BootSpace.gap2,
          BootAlert.warning(
            'Your trial expires in 3 days. Upgrade to keep pro features.',
            dismissible: true,
          ),
          BootSpace.gap2,
          BootAlert.danger(
            'Unable to reach payment gateway. Please retry.',
            title: 'Connection Error',
          ),
          BootSpace.gap3,
          const Text('Progress Bars:',
              style: TextStyle(fontWeight: FontWeight.w600)),
          BootSpace.gap2,
          const BootProgress(
            value: 0.72,
            variant: BootVariant.primary,
            height: 20,
            showLabel: true,
          ),
          BootSpace.gap2,
          const BootProgress(
            value: 0.45,
            variant: BootVariant.success,
            height: 10,
          ),
          BootSpace.gap3,
          Row(
            children: [
              const BootSpinner(size: BootSize.sm),
              BootSpace.gap3,
              const BootSpinner(
                  size: BootSize.md, variant: BootVariant.success),
              BootSpace.gap3,
              BootButton.primary(
                'Open BootModal',
                icon: Icons.open_in_new,
                onPressed: () {
                  BootModal.show(
                    context: context,
                    title: 'Confirm Deployment',
                    body: const Text(
                      'Are you sure you want to deploy version 2.4.0 to production? This action will notify all team members.',
                    ),
                    actions: [
                      BootButton.secondary(
                        'Cancel',
                        onPressed: () => Navigator.of(context).pop(),
                      ).outline,
                      BootButton.success(
                        'Deploy Now',
                        onPressed: () => Navigator.of(context).pop(),
                      ),
                    ],
                  );
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class FormInputsSection extends StatefulWidget {
  const FormInputsSection({super.key});

  @override
  State<FormInputsSection> createState() => _FormInputsSectionState();
}

class _FormInputsSectionState extends State<FormInputsSection> {
  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  String? _emailError;
  bool _obscure = true;

  @override
  void dispose() {
    _emailCtrl.dispose();
    _passCtrl.dispose();
    super.dispose();
  }

  void _validateAndSubmit() {
    setState(() {
      if (!_emailCtrl.text.contains('@')) {
        _emailError = 'Please enter a valid email address.';
      } else {
        _emailError = null;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Signed in as ${_emailCtrl.text}')),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return BootCard(
      header: BootText.h5('4. Responsive Form Inputs (BootInput)'),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          BootRow(
            children: [
              BootCol(
                xs: 12,
                md: 6,
                child: BootInput(
                  label: 'Email Address',
                  placeholder: 'name@company.com',
                  helperText: 'We never share your email.',
                  errorText: _emailError,
                  controller: _emailCtrl,
                  keyboardType: TextInputType.emailAddress,
                  prefixIcon: const Icon(Icons.email_outlined, size: 20),
                ),
              ),
              BootCol(
                xs: 12,
                md: 6,
                child: BootInput(
                  label: 'Password',
                  placeholder: 'Enter password',
                  controller: _passCtrl,
                  obscureText: _obscure,
                  prefixIcon: const Icon(Icons.lock_outline, size: 20),
                  suffixIcon: IconButton(
                    icon: Icon(
                      _obscure ? Icons.visibility_off : Icons.visibility,
                      size: 20,
                    ),
                    onPressed: () => setState(() => _obscure = !_obscure),
                  ),
                ),
              ),
            ],
          ),
          BootSpace.gap3,
          BootButton.primary(
            'Validate & Sign In',
            icon: Icons.login,
            onPressed: _validateAndSubmit,
          ),
        ],
      ),
    );
  }
}
