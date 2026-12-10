import 'package:flutter/material.dart';
import '../widgets/ui_kit.dart';

/// F03 · 시안 작성
/// 내장 샘플 + 설명으로 후보 묶음 게시. 새 버전 부여.
class F03Screen extends StatelessWidget {
  const F03Screen({super.key});
  @override
  Widget build(BuildContext context) => UiPage(
    id: "F03", title: "시안 작성", mode: "page", action: "시안 올리기",
    children: <Widget>[
      const UiNote("판매자 · 그림 맞춤 도장 · DT-001"),
      const UiField("시안 버전","v2 · 자동 부여"),
      const UiButton("후보 A 샘플 선택", secondary: true, disabled: false),
      const UiArt("후보 A",body: false),
      const UiField("시안 설명","외곽선을 두껍게 다듬었어요."),
      const UiButton("후보 추가", secondary: true, disabled: false),
      const UiNote("후보 묶음을 등록하면 구매자 확정을 기다려요.")
    ]
  );
}
