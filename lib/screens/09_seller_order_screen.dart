import 'package:flutter/material.dart';

import '../notion_ui/screens/f01_screen.dart' as orders_ui;
import '../notion_ui/screens/f03_screen.dart' as proposal_ui;
import '../notion_ui/screens/f04_screen.dart' as diy_ui;
import '../notion_ui/screens/f05_screen.dart' as waiting_ui;
import '../notion_ui/screens/f06_screen.dart' as production_ui;
import '../notion_ui/screens/f07_screen.dart' as completed_ui;
import '../notion_ui/screens/f08_screen.dart' as approval_ui;
import '../notion_ui/screens/f09_screen.dart' as shipping_ui;
import '../notion_ui/screens/f10_screen.dart' as confirm_ui;
import '../notion_ui/screens/f11_screen.dart' as delivery_ui;
import '../notion_ui/screens/f12_screen.dart' as alternative_ui;
import '../notion_ui/screens/f13_screen.dart' as cancel_ui;

// 판매자가 구매자의 주문을 확인하고 관리하는 화면입니다.
// 팀원이 제작한 판매자 주문 관리 UI를 재사용합니다.
//
// TODO: 판매자가 관리할 주문 목록을 조회합니다.
// TODO: 주문별 상세 정보를 표시합니다.
// TODO: 디자인 시안 등록 및 수정 기능을 구현합니다.
// TODO: 완성품 등록 및 승인 여부를 확인합니다.
// TODO: 발송 및 주문 상태 변경 기능을 구현합니다.
// TODO: 모의 주문 취소 기능을 구현합니다.
// TODO: 변경된 주문 상태를 AppMemory에 반영합니다.

class SellerOrderScreen extends StatelessWidget {
  final String screenId;

  const SellerOrderScreen({
    super.key,
    required this.screenId,
  });

  @override
  Widget build(BuildContext context) {
    switch (screenId) {
      // 판매자 주문 관리
      case 'F01':
        return const orders_ui.F01Screen();

      // 시안 작성
      case 'F03':
        return const proposal_ui.F03Screen();

      // DIY 시안 작성
      case 'F04':
        return const diy_ui.F04Screen();

      // 구매자 확정 대기
      case 'F05':
        return const waiting_ui.F05Screen();

      // 제작 관리
      case 'F06':
        return const production_ui.F06Screen();

      // 완성품 등록
      case 'F07':
        return const completed_ui.F07Screen();

      // 완성품 승인 대기
      case 'F08':
        return const approval_ui.F08Screen();

      // 발송 처리
      case 'F09':
        return const shipping_ui.F09Screen();

      // 발송 확인
      case 'F10':
        return const confirm_ui.F10Screen();

      // 판매자 배송 현황
      case 'F11':
        return const delivery_ui.F11Screen();

      // 제작 불가 및 대안 안내
      case 'F12':
        return const alternative_ui.F12Screen();

      // 모의 취소 확인
      case 'F13':
        return const cancel_ui.F13Screen();

      default:
        return const Scaffold(
          body: Center(
            child: Text('판매자 주문 정보를 찾을 수 없습니다.'),
          ),
        );
    }
  }
}