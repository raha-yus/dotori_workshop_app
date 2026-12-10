import 'package:flutter/material.dart';
import '../widgets/ui_kit.dart';

/// E07 · 시안 확정 확인
/// 최신본·자료 ID 재검사 후 승인자와 시각 기록.
class E07Screen extends StatelessWidget {
  const E07Screen({super.key});
  @override
  Widget build(BuildContext context) => UiPage(
    id: "E07", title: "시안 확정 확인", mode: "dialog", action: "",
    children: <Widget>[
      const UiArt("시안 v2 · A",body: false),
      UiCard("이 시안으로 제작할까요?",<Widget>[
            const UiText("확정 후 이 시안으로 제작을 시작해요.",level: 0),
            const UiRow("자료 ID","PROP-002-A"),
            const UiRow("버전","v2")
          ]),
      const UiButton("확정하고 제작 시작", secondary: false, disabled: false),
      const UiButton("다시 살펴보기", secondary: true, disabled: false)
    ]
  );
}
