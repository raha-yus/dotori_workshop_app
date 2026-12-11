import 'package:flutter/material.dart';

import '../notion_ui/screens/b03_screen.dart' as standard_ui;
import '../notion_ui/screens/b04_screen.dart' as custom_ui;
import '../notion_ui/screens/b05_screen.dart' as diy_ui;

import '../notion_ui/screens/b07_screen.dart' as standard_option_ui;
import '../notion_ui/screens/b08_screen.dart' as custom_option_ui;
import '../notion_ui/screens/b09_screen.dart' as diy_option_ui;

// 상품 상세 화면 및 상품 옵션 화면을 관리합니다.
// 실제 주문 및 데이터 저장 기능은 이후 연결합니다.

class ProductScreen extends StatelessWidget {
  final String productName;

  // 상품 상세 화면과 옵션 화면을 구분합니다.
  final bool showOptions;

  const ProductScreen({
    super.key,
    required this.productName,
    this.showOptions = false,
  });

  @override
  Widget build(BuildContext context) {
    switch (productName) {
      // 일반 도장
      case '일반 도장':
        return showOptions
            ? const standard_option_ui.B07Screen()
            : const standard_ui.B03Screen();

      // 그림 맞춤 도장
      case '그림 맞춤 도장':
        return showOptions
            ? const custom_option_ui.B08Screen()
            : const custom_ui.B04Screen();

      // 전체 DIY 맞춤 도장
      case '전체 DIY 맞춤 도장':
        return showOptions
            ? const diy_option_ui.B09Screen()
            : const diy_ui.B05Screen();

      default:
        return Scaffold(
          appBar: AppBar(
            title: const Text('상품 안내'),
          ),
          body: const Center(
            child: Text('상품 정보를 찾을 수 없습니다.'),
          ),
        );
    }
  }
}