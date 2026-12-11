import 'package:flutter/material.dart';

import '../constants/app_constants.dart';
import '../notion_ui/screens/b01_screen.dart' as buyer_ui;
import '../notion_ui/widgets/ui_kit.dart' show preview;
import '09_seller_order_screen.dart';

// 구매자와 판매자의 홈 화면을 구분합니다.

class HomeScreen extends StatelessWidget {
  final String role;

  const HomeScreen({
    super.key,
    required this.role,
  });

  @override
  Widget build(BuildContext context) {
    final isBuyer = role == AppConstants.buyerRole;
    final selectedRole = isBuyer ? '구매자' : '판매자';

    // Notion UI의 역할 정보를 설정합니다.
    if (preview.role != selectedRole) {
      preview.update(() {
        preview.role = selectedRole;
      });
    }

    // 구매자 홈 화면
    if (isBuyer) {
      return const buyer_ui.B01Screen();
    }

    // 판매자 주문 관리 화면
    return const SellerOrderScreen(screenId: 'F01');
  }
}