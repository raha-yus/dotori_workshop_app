import 'package:flutter/material.dart';
import '../widgets/ui_kit.dart';

/// G05 · 새 버전 확인
/// 동시 등록·확정 충돌. 구버전 확정 차단.
class G05Screen extends StatelessWidget {
  const G05Screen({super.key});
  @override
  Widget build(BuildContext context) => UiPage(
    id: "G05", title: "새 버전 확인", mode: "dialog", action: "최신 시안 보기",
    children: <Widget>[
      UiCard("새로운 시안이 등록됐어요",<Widget>[
            const UiText("현재 화면은 이전 시안이에요.\n최신 시안을 다시 확인해주세요.",level: 0)
          ]),
      const UiRow("이전 버전","v1"),
      const UiRow("최신 버전","v2")
    ]
  );
}
