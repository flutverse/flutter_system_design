import 'package:flutter/material.dart';

import '../../features/views/Layout/pages/about.dart';
import '../../features/views/Layout/pages/contact.dart';
import '../../features/views/Layout/pages/helps.dart';
import '../../features/views/Layout/pages/notFound.dart';
import '../../features/views/Layout/pages/notification.dart';
import '../../features/views/Layout/pages/privacyPolicy.dart';
import '../../features/views/Layout/pages/profile.dart';
import '../../features/views/Layout/pages/settings.dart';
import '../../features/views/Layout/pages/termsConditions.dart';

import '../platform_config/platformDetector.dart';

/// =============================================================
/// APPLICATION ROUTES
/// =============================================================

class AppRoutes {
  AppRoutes._();

  static const String home = '/';
  static const String responsiveHome = '/';

  static const String notification = '/notification';
  static const String profile = '/profile';
  static const String settings = '/settings';

  static const String about = '/about';
  static const String contact = '/contact';

  static const String termsConditions = '/terms-conditions';
  static const String privacyPolicy = '/privacy-policy';
  static const String help = '/helps';

  static Map<String, WidgetBuilder> get routes => AppRouting.routes;
}

/// =============================================================
/// CENTRAL ROUTING CONFIGURATION
/// =============================================================

class AppRouting {
  AppRouting._();

  static final Map<String, WidgetBuilder> routes = {
    // Automatically select the correct platform layout.
    AppRoutes.responsiveHome: (_) => PlatformDetector.home,

    // Application pages.
    AppRoutes.notification: (_) => const NotificationPage(),
    AppRoutes.profile: (_) => const ProfilePage(),
    AppRoutes.settings: (_) => const Settings(),

    // Information pages.
    AppRoutes.about: (_) => const AboutPage(),
    AppRoutes.contact: (_) => const ContactPage(),

    // Policy pages.
    AppRoutes.termsConditions: (_) => const TermsConditionsPage(),
    AppRoutes.privacyPolicy: (_) => const PrivacyPolicyPage(),

    // Help page.
    AppRoutes.help: (_) => const Helps(),
  };

  /// Handle unknown routes.
  static Route<dynamic> onUnknownRoute(RouteSettings settings) {
    return MaterialPageRoute<void>(
      settings: settings,
      builder: (_) => const NotFoundPage(),
    );
  }
}
