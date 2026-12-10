import 'package:flutter/material.dart';

import '../notion_ui/screens/e05_screen.dart';
import '../notion_ui/screens/e17_screen.dart';
import '../notion_ui/screens/f02_screen.dart';
import '../notion_ui/widgets/ui_kit.dart';

class ConversationScreen extends StatelessWidget {
  const ConversationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    if (preview.role == '판매자') {
      return const F02Screen();
    }
    if (preview.product == '일반 도장') {
      return const E17Screen();
    }
    return const E05Screen();
  }
}
