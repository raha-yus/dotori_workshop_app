import 'package:flutter/material.dart';

import '../notion_ui/screens/b03_screen.dart' as standard_ui;
import '../notion_ui/screens/b04_screen.dart' as custom_ui;
import '../notion_ui/screens/b05_screen.dart' as diy_ui;

// 상품 종류에 맞는 Notion UI 상세 화면을 연결합니다.
// 실제 주문 및 데이터 저장 기능은 이후 연결합니다.
class ProductScreen extends StatelessWidget {
  final String productName;

  const ProductScreen({
    super.key,
    required this.productName,
  });

  @override
  Widget build(BuildContext context) {
    switch (productName) {
      case '일반 도장':
        return const standard_ui.B03Screen();

      case '그림 맞춤 도장':
        return const custom_ui.B04Screen();

      case '전체 DIY 맞춤 도장':
        return const diy_ui.B05Screen();

      default:
        return Scaffold(
          appBar: AppBar(title: const Text('상품 안내')),
          body: const Center(
            child: Text('상품 정보를 찾을 수 없습니다.'),
          ),
        );
    }
  }
}