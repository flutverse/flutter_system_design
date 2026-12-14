import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';

import '../../features/views/Layout/component/pages/about.dart';
import '../../features/views/Layout/component/pages/contact.dart';
import '../../features/views/Layout/component/pages/helps.dart';
import '../../features/views/Layout/component/pages/notFound.dart';
import '../../features/views/Layout/component/pages/notification.dart';
import '../../features/views/Layout/component/pages/privacyPolicy.dart';
import '../../features/views/Layout/component/pages/profile.dart';
import '../../features/views/Layout/component/pages/settings.dart';
import '../../features/views/Layout/component/pages/termsConditions.dart';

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
    final builder = (_) => const NotFoundPage();
    if (!kIsWeb && defaultTargetPlatform == TargetPlatform.iOS) {
      return CupertinoPageRoute<void>(settings: settings, builder: builder);
    }
    return MaterialPageRoute<void>(settings: settings, builder: builder);
  }
}
