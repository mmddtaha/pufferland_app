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
      home: SafeArea(child: const WebViewPage()),
    );
  }
}