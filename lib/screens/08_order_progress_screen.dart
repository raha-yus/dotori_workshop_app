import 'package:flutter/material.dart';

import '../notion_ui/screens/e10_screen.dart' as production_ui;
import '../notion_ui/screens/e11_screen.dart' as completed_ui;
import '../notion_ui/screens/e12_screen.dart' as confirm_ui;
import '../notion_ui/screens/e13_screen.dart' as waiting_ui;
import '../notion_ui/screens/e14_screen.dart' as delivery_ui;
import '../notion_ui/screens/e15_screen.dart' as arrival_ui;
import '../notion_ui/screens/e16_screen.dart' as received_ui;

// 구매자가 주문 제작 및 배송 진행 상황을 확인하는 화면입니다.
// 팀원이 제작한 E10~E16 UI를 재사용합니다.
//
// TODO: Order 모델과 AppMemory를 연결합니다.
// TODO: 주문의 현재 진행 상태를 화면에 반영합니다.
// TODO: 완성품 승인 정보를 저장합니다.
// TODO: 배송 및 수령 완료 상태를 반영합니다.
// TODO: StatusHistory 모델과 상태 변경 이력을 연결합니다.

class OrderProgressScreen extends StatelessWidget {
  final String screenId;

  const OrderProgressScreen({
    super.key,
    required this.screenId,
  });

  @override
  Widget build(BuildContext context) {
    switch (screenId) {
      // 제작 중
      case 'E10':
        return const production_ui.E10Screen();

      // 완성품 확인
      case 'E11':
        return const completed_ui.E11Screen();

      // 완성품 확정 확인
      case 'E12':
        return const confirm_ui.E12Screen();

      // 발송 대기
      case 'E13':
        return const waiting_ui.E13Screen();

      // 배송 중
      case 'E14':
        return const delivery_ui.E14Screen();

      // 도착 확인
      case 'E15':
        return const arrival_ui.E15Screen();

      // 수령 완료
      case 'E16':
        return const received_ui.E16Screen();

      default:
        return const Scaffold(
          body: Center(
            child: Text('주문 진행 정보를 찾을 수 없습니다.'),
          ),
        );
    }
  }
}