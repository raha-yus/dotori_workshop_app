import 'package:flutter/material.dart';
import '../widgets/ui_kit.dart';

/// G09 · 확정 처리 실패
/// 승인·발송·도착 상태 저장 실패에 문구를 맞춰 재사용.
class G09Screen extends StatelessWidget {
  const G09Screen({super.key});
  @override
  Widget build(BuildContext context) => UiPage(
    id: "G09", title: "확정 처리 실패", mode: "page", action: "다시 확정하기",
    children: <Widget>[
      UiCard("확정 내용을 저장하지 못했어요",<Widget>[
            const UiText("현재 단계는 변경되지 않았어요.\n시안을 확인하고 다시 시도해주세요.",level: 0)
          ]),
      const UiRow("대상 시안","v2 · A")
    ]
  );
}
