import 'package:flutter/material.dart';

import '../notion_ui/screens/e10_screen.dart';
import '../notion_ui/screens/e17_screen.dart';
import '../notion_ui/widgets/ui_kit.dart';

class OrderProgressScreen extends StatelessWidget {
  const OrderProgressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    if (preview.product == '일반 도장') {
      return const E17Screen();
    }
    return const E10Screen();
  }
}
