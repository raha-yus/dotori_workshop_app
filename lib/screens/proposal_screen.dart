import 'package:flutter/material.dart';

import '../notion_ui/screens/e05_screen.dart' as design_ui;
import '../notion_ui/screens/e06_screen.dart' as diy_ui;
import '../notion_ui/screens/e07_screen.dart' as confirm_ui;
import '../notion_ui/screens/e08_screen.dart' as revision_ui;
import '../notion_ui/screens/e09_screen.dart' as history_ui;

// 판매자가 전달한 디자인 시안을 확인하고 승인하는 화면입니다.
// 팀원이 제작한 E05~E09 UI를 재사용합니다.
//
// TODO: Proposal 모델 및 AppMemory를 연결합니다.
// TODO: 최신 시안과 이전 시안을 구분합니다.
// TODO: 구매자의 시안 선택 및 승인 기능을 구현합니다.
// TODO: 수정 요청 및 승인 기록을 저장합니다.

class ProposalScreen extends StatelessWidget {
  final String screenId;

  const ProposalScreen({
    super.key,
    required this.screenId,
  });

  @override
  Widget build(BuildContext context) {
    switch (screenId) {
      // 그림 맞춤 도장 시안 선택
      case 'E05':
        return const design_ui.E05Screen();

      // 전체 DIY 맞춤 도장 시안 선택
      case 'E06':
        return const diy_ui.E06Screen();

      // 시안 확정 확인
      case 'E07':
        return const confirm_ui.E07Screen();

      // 수정 요청 작성
      case 'E08':
        return const revision_ui.E08Screen();

      // 이전 시안 보기
      case 'E09':
        return const history_ui.E09Screen();

      default:
        return const Scaffold(
          body: Center(
            child: Text('시안 정보를 찾을 수 없습니다.'),
          ),
        );
    }
  }
}