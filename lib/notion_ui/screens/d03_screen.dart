import 'package:flutter/material.dart';
import '../widgets/ui_kit.dart';

/// D03 · 파일함
/// 자료 유형별 모아보기. 확정본 ID·버전·확정자·시각 표시.
class D03Screen extends StatelessWidget {
  const D03Screen({super.key});
  @override
  Widget build(BuildContext context) => UiPage(
    id: "D03", title: "파일함", mode: "page", action: "",
    children: <Widget>[
      const UiTabs(<String>["구매자 자료","시안","확정본","완성품"]),
      UiCard("원본 그림 · 샘플",<Widget>[
            const UiArt("sample_drawing_01.png",body: false),
            const UiRow("구매자 등록","11.25 14:10")
          ]),
      UiCard("시안 v2 · 최신",<Widget>[
            const UiRow("몸체 + 도장면","열기  ›")
          ]),
      UiCard("시안 v1 · 이전",<Widget>[
            const UiRow("열람 전용","열기  ›")
          ])
    ]
  );
}
