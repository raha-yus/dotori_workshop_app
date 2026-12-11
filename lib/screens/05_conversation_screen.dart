import 'package:flutter/material.dart';

import '../constants/app_constants.dart';
import '../notion_ui/screens/e17_screen.dart' as standard_ui;
import '../notion_ui/screens/f02_screen.dart' as seller_ui;

import '07_proposal_screen.dart';

// 구매자와 판매자의 주문 관련 소통 화면입니다.
// 팀원이 제작한 Notion UI를 재사용합니다.
//
// TODO: Message 모델과 AppMemory를 연결합니다.
// TODO: 주문별 메시지 조회 및 전송 기능을 구현합니다.
// TODO: 맞춤 도장의 진행 단계별 화면 연결을 구현합니다.

class ConversationScreen extends StatelessWidget {
  final String role;
  final String productName;

  const ConversationScreen({
    super.key,
    required this.role,
    required this.productName,
  });

  @override
  Widget build(BuildContext context) {
    // 판매자 접수 자료 확인 화면
    if (role == AppConstants.sellerRole) {
      return const seller_ui.F02Screen();
    }

    // 구매자의 상품 종류에 따른 소통 화면
    switch (productName) {
      // 일반 도장 소통방
      case '일반 도장':
        return const standard_ui.E17Screen();

      // 그림 맞춤 도장 시안 선택
      case '그림 맞춤 도장':
        return const ProposalScreen(screenId: 'E05');

      // 전체 DIY 맞춤 도장 시안 선택
      case '전체 DIY 맞춤 도장':
        return const ProposalScreen(screenId: 'E06');

      default:
        return const Scaffold(
          body: Center(
            child: Text('소통방 정보를 찾을 수 없습니다.'),
          ),
        );
    }
  }
}