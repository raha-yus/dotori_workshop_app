import 'package:flutter/material.dart';

import '../notion_ui/screens/b03_screen.dart';
import '../notion_ui/screens/b04_screen.dart';
import '../notion_ui/screens/b05_screen.dart';

class ProductScreen extends StatelessWidget {
  final String productName;

  const ProductScreen({super.key, required this.productName});

  @override
  Widget build(BuildContext context) {
    switch (productName) {
      case '일반 도장':
        return const B03Screen();
      case '전체 DIY 맞춤 도장':
        return const B05Screen();
      case '그림 맞춤 도장':
      default:
        return const B04Screen();
    }
  }
}
