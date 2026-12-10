import 'package:flutter/material.dart';
import 'notion_ui/main.dart' as original_ui;

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) => const original_ui.DotoriApp();
}
