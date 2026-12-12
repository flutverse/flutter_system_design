import 'package:flutter/material.dart';

import 'package:flutterui/views/pages/information_page.dart';

class InfoDestination {
  const InfoDestination({
    required this.label,
    required this.icon,
    required this.pageBuilder,
  });

  final String label;
  final IconData icon;
  final WidgetBuilder pageBuilder;
}

Widget _buildAboutPage(BuildContext context) => const InformationPage(
  title: 'About',
  icon: Icons.info_outline,
  introduction: 'Learn more about this application.',
  sections: <InformationSection>[
    InformationSection(
      title: 'About this app',
      body: 'Add your app description, purpose, and organization details here.',
    ),
    InformationSection(
      title: 'Version',
      body: 'Add the current app version and release information here.',
    ),
  ],
);

Widget _buildTermsPage(BuildContext context) => const InformationPage(
  title: 'Terms & Conditions',
  icon: Icons.description_outlined,
  introduction: 'Review the terms that apply when using this application.',
  sections: <InformationSection>[
    InformationSection(
      title: 'Using the app',
      body:
          'Insert your approved terms of use here, including any rules for account access and acceptable use.',
    ),
    InformationSection(
      title: 'Content and services',
      body:
          'Describe the ownership, availability, and limits of the content and services provided by your app.',
    ),
    InformationSection(
      title: 'Contact',
      body:
          'Add the appropriate contact information for questions about these terms.',
    ),
  ],
);

Widget _buildPrivacyPage(BuildContext context) => const InformationPage(
  title: 'Privacy Policy',
  icon: Icons.privacy_tip_outlined,
  introduction: 'Find out how this application handles personal information.',
  sections: <InformationSection>[
    InformationSection(
      title: 'Information collected',
      body: 'Describe the information your app collects and why it is needed.',
    ),
    InformationSection(
      title: 'Use and sharing',
      body: 'Explain how information is used, stored, and shared.',
    ),
    InformationSection(
      title: 'Contact',
      body: 'Add the appropriate contact information for privacy questions.',
    ),
  ],
);

const List<InfoDestination> kInfoDestinations = <InfoDestination>[
  InfoDestination(
    label: 'About',
    icon: Icons.info_outline,
    pageBuilder: _buildAboutPage,
  ),
  InfoDestination(
    label: 'Terms & Conditions',
    icon: Icons.description_outlined,
    pageBuilder: _buildTermsPage,
  ),
  InfoDestination(
    label: 'Privacy Policy',
    icon: Icons.privacy_tip_outlined,
    pageBuilder: _buildPrivacyPage,
  ),
];
