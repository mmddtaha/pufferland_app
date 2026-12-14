import 'package:material_ui/material_ui.dart';
import 'package:pufferland_app/pages/web_view_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: Colors.black,
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFF00B8D9),
          secondary: Color(0xFF35D5E8),
          surface: Color(0xFF121212)
        )
      ),
      home: SafeArea(child: const WebViewPage()),
    );
  }
}