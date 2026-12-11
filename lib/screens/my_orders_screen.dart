import 'package:flutter/material.dart';
import '../notion_ui/screens/d01_screen.dart' as orders_ui;

// 구매자가 자신의 주문 내역을 확인하는 화면입니다.
// 팀원이 제작한 D01 내 주문 UI를 재사용합니다.
//
// TODO: 구매자 본인의 주문 데이터만 조회하도록 구현합니다.
// TODO: 실제 주문 상태, 날짜, 금액, 새 메시지 여부를 연결합니다.
// TODO: 주문 상세 및 소통방 이동 기능을 연결합니다.
// TODO: 주문이 없는 경우 빈 목록을 표시합니다.

class MyOrdersScreen extends StatelessWidget {
  const MyOrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const orders_ui.D01Screen();
  }
}