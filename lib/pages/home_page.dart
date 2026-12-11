import 'package:flutter/material.dart';

// import '../widgets/responsive_page.dart';


import '../screens/01.content/01.text.dart';
import '../screens/01.content/02.icon.dart';
import '../screens/01.content/03.image.dart';
import '../screens/01.content/04.audio.dart';
import '../screens/01.content/05.video.dart';
import '../screens/01.content/06.document.dart' as documents;
import '../screens/02.layout/03.row_column_expanded.dart';
import '../screens/02.layout/container.dart';
import '../screens/02.layout/table.dart';
import '../screens/03.Scrall_view.dart/01.Listview_builder.dart';
import '../screens/03.Scrall_view.dart/02.gridview_builder.dart';
import '../screens/03.Scrall_view.dart/03.pageview.dart';
import '../screens/04.buttons_and_inputs/01.buttons.dart';
import '../screens/04.buttons_and_inputs/02.input.dart';
import '../screens/05.from/01.login_from.dart';
import '../screens/05.from/02.registration_from.dart';
import '../screens/06.navigation/01.bottom_navigation.dart';
import '../screens/06.navigation/02.drawer_navigation.dart';
import '../screens/06.navigation/03.top_navigation.dart';
import '../screens/06.navigation/04.side_navigation.dart';
import '../screens/07.responsive/01.fluid_layout.dart';
import '../screens/07.responsive/02.singleChildScrollView.dart';
import '../screens/07.responsive/03.wrap.dart';
import '../screens/07.responsive/04.adaptive_layout.dart';
import '../screens/07.responsive/05.platform_detection.dart';
import '../screens/08.interactions/01.state_and_dialogs.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Flutter UI Examples')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'Choose a folder to explore its examples.',
            style: TextStyle(fontSize: 18),
          ),
          const SizedBox(height: 12),
          _folder('1. Content', Icons.article, [
            _example(context, 'Text', (_) => buildTextExample()),
            _example(context, 'Icons', (_) => buildIconExample()),
            _example(context, 'Image', (_) => buildImageExample()),
            _example(
              context,
              'Audio player',
              (_) => const WorkableAudioPlayerWidget(),
            ),
            _example(
              context,
              'Video player',
              (_) => const WorkableVideoPlayerWidget(),
            ),
            _example(
              context,
              'Documents',
              (_) => const documents.DocumentHome(),
            ),
          ]),
          _folder('2. Layout', Icons.dashboard, [
            _example(
              context,
              'Rows and columns',
              (_) => buildColumnRowProfileWidget(),
            ),
            _example(context, 'Container', (_) => buildCustomContainerWidget()),
            _example(context, 'Table', (_) => buildTableWidget()),
          ]),
          _folder('3. Scroll views', Icons.view_list, [
            _example(context, 'List view', (_) => buildListViewBuilderWidget()),
            _example(context, 'Grid view', (_) => buildGridViewBuilderWidget()),
            _example(
              context,
              'Page view',
              (_) => const PageViewWidgetSection(),
            ),
          ]),
          _folder('4. Buttons and inputs', Icons.touch_app, [
            _example(context, 'Buttons', buildButtonExamplesWidget),
            _example(
              context,
              'Input field',
              (_) => const InputFieldWidgetSection(),
            ),
          ]),
          _folder('5. Forms', Icons.assignment, [
            _example(context, 'Login form', (_) => const LoginFormWidget()),
            _example(
              context,
              'Registration form',
              (_) => const RegistrationFormWidget(),
            ),
          ]),
          _folder('6. Navigation', Icons.navigation, [
            _example(
              context,
              'Bottom navigation',
              (_) => const BottomNavExampleWidget(),
            ),
            _example(
              context,
              'Drawer navigation',
              (_) => const DrawerNavigationWidget(),
            ),
            _example(
              context,
              'Top navigation',
              (_) => const TopTabNavigationWidget(),
            ),
            _example(
              context,
              'Side navigation',
              (_) => const SideNavigationRailWidget(),
            ),
          ]),
          _folder('7. Responsive layouts', Icons.devices, [
            _example(
              context,
              'Fluid layout',
              (_) => buildExpandedExampleWidget(),
            ),
            _example(
              context,
              'Scrollable layout',
              (_) => buildScrollableFormContainerWidget(),
            ),
            _example(context, 'Wrap layout', (_) => buildWrapTagsWidget()),
            _example(
              context,
              'Adaptive layout',
              (_) => const LayoutBuilderExampleWidget(),
            ),
            _example(
              context,
              'Platform detection',
              (_) => buildPlatformDetectionWidget(),
            ),
          ]),
          _folder('8. State and interactions', Icons.touch_app, [
            _example(
              context,
              'Counter, switch, checkbox and dialog',
              (_) => const StateAndDialogsExample(),
            ),
          ]),
        ],
      ),
    );
  }

  Widget _folder(String title, IconData icon, List<Widget> examples) {
    return Card(
      child: ExpansionTile(
        leading: Icon(icon),
        title: Text(title),
        children: examples,
      ),
    );
  }

  Widget _example(BuildContext context, String title, WidgetBuilder builder) {
    return ListTile(
      title: Text(title),
      trailing: const Icon(Icons.arrow_forward),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute<void>(
            builder: (pageContext) {
              final example = builder(pageContext);
              if (example is Scaffold || example is documents.DocumentHome) {
                return example;
              }

              final body = example is SingleChildScrollView
                  ? example
                  : SingleChildScrollView(child: example);

              return Scaffold(
                appBar: AppBar(title: Text(title)),
                body: SafeArea(child: body),
              );
            },
          ),
        );
      },
    );
  }
}
