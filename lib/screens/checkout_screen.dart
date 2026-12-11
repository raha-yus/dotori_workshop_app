import 'package:flutter/material.dart';

import '../notion_ui/screens/c01_screen.dart' as order_ui;
import '../notion_ui/screens/c02_screen.dart' as validation_ui;
import '../notion_ui/screens/c03_screen.dart' as payment_ui;
import '../notion_ui/screens/c04_screen.dart' as processing_ui;
import '../notion_ui/screens/c05_screen.dart' as failure_ui;
import '../notion_ui/screens/c06_screen.dart' as success_ui;

// 상품 주문 정보 입력 및 모의 결제를 관리하는 화면입니다.
// 팀원이 제작한 C01~C06 UI를 재사용합니다.
//
// TODO: 상품 및 선택 옵션 정보를 전달받습니다.
// TODO: 주문자 및 배송 정보를 입력받습니다.
// TODO: 필수 입력값을 검사합니다.
// TODO: 상품 가격과 배송비를 계산합니다.
// TODO: 모의 결제 성공 및 실패를 처리합니다.
// TODO: 중복 주문 생성을 방지합니다.
// TODO: Order 모델을 이용하여 주문을 생성합니다.
// TODO: 생성된 주문을 AppMemory에 저장합니다.
// TODO: 상품 종류에 맞는 소통방으로 이동합니다.

class CheckoutScreen extends StatelessWidget {
  final String screenId;

  const CheckoutScreen({
    super.key,
    required this.screenId,
  });

  @override
  Widget build(BuildContext context) {
    switch (screenId) {
      // 주문 정보 입력
      case 'C01':
        return const order_ui.C01Screen();

      // 입력값 확인
      case 'C02':
        return const validation_ui.C02Screen();

      // 모의 결제
      case 'C03':
        return const payment_ui.C03Screen();

      // 결제 처리 중
      case 'C04':
        return const processing_ui.C04Screen();

      // 결제 실패
      case 'C05':
        return const failure_ui.C05Screen();

      // 주문 완료
      case 'C06':
        return const success_ui.C06Screen();

      default:
        return const Scaffold(
          body: Center(
            child: Text('주문 정보를 찾을 수 없습니다.'),
          ),
        );
    }
  }
}