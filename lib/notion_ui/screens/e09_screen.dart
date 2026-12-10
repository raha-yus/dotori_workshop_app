import 'package:flutter/material.dart';
import '../widgets/ui_kit.dart';

/// E09 · 이전 시안 보기
/// 덮어쓰기·삭제 없이 버전 보관. 이전 확정 버튼 비활성화.
class E09Screen extends StatelessWidget {
  const E09Screen({super.key});
  @override
  Widget build(BuildContext context) => UiPage(
    id: "E09", title: "이전 시안 보기", mode: "page", action: "최신 시안 보기",
    children: <Widget>[
      UiCard("시안 v1 · 열람 전용",<Widget>[
            const UiArt("이전 시안",body: false),
            const UiButton("이전 시안은 확정할 수 없어요", secondary: false, disabled: true)
          ]),
      const UiNote("새로운 시안 v2가 등록됐어요. 최신 시안으로 돌아가 확인해주세요.")
    ]
  );
}
