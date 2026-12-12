import 'package:flutter/material.dart';
import '../notion_ui/screens/d01_screen.dart' as orders_ui;

// 구매자가 자신의 주문 내역을 확인하는 화면입니다.
// 팀원이 제작한 D01 내 주문 UI를 재사용합니다.
//

class MyOrdersScreen extends StatelessWidget {
  const MyOrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const orders_ui.D01Screen();
  }
}