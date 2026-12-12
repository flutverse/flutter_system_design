import 'package:flutter/material.dart';
import 'package:flutterui/views/home_view.dart';
// import 'pages/page_one.dart';
// import 'pages/page_two.dart';

/// Central place for every named route in the app.
///
/// Add a new page here and it becomes reachable through [MaterialApp.routes].
class AppRoutes {
  AppRoutes._();

  static const String home = '/';
  // static const String pageOne = '/page-one';
  // static const String pageTwo = '/page-two';

  static Map<String, WidgetBuilder> get routes => <String, WidgetBuilder>{
    home: (_) => const HomeView(),
    // pageOne: (_) => const PageOne(),
    // pageTwo: (_) => const PageTwo(),
  };
}
