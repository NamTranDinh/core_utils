import 'package:core_utils/core_utils.dart';
import 'package:flutter/material.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await LocalStorage.init();
  runApp(const ExampleApp());
}

class ExampleApp extends StatelessWidget {
  const ExampleApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'core_utils example',
      theme: ThemeData.light(),
      darkTheme: ThemeData.dark(),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    return Scaffold(
      appBar: AppBar(title: const Text('core_utils')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text('Width: ${context.screenWidth}'),
          Text('Is dark: ${context.isDarkMode}'),
          const Divider(),
          Text('Today: ${now.format()}'),
          Text('Time ago: ${DateTimeUtils.timeAgo(now.subtract(2.hours))}'),
          const Divider(),
          Text("Email valid: ${AppValidator.isValidEmail('hi@flutter.dev')}"),
          Text("Diacritics: ${'Tiếng Việt'.removeDiacritics}"),
          Text("Mask: ${'1234567890'.mask(start: 2, end: 6)}"),
          const Divider(),
          ElevatedButton(
            onPressed: () => LauncherUtils.openUrl('https://flutter.dev'),
            child: const Text('Open flutter.dev'),
          ),
          ElevatedButton(
            onPressed: () async {
              await ClipboardUtils.copy('Hello clipboard');
              if (!context.mounted) return;
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(const SnackBar(content: Text('Copied!')));
            },
            child: const Text('Copy text'),
          ),
        ],
      ),
    );
  }
}
