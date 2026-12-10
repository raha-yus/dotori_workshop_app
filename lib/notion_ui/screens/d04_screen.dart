import 'package:flutter/material.dart';
import '../widgets/ui_kit.dart';

/// D04 · 자료 크게 보기
/// 이미지 확대 보기. 열람 자료의 버전과 역할 확인.
class D04Screen extends StatelessWidget {
  const D04Screen({super.key});
  @override
  Widget build(BuildContext context) => UiPage(
    id: "D04", title: "자료 크게 보기", mode: "page", action: "선택하고 돌아가기",
    children: <Widget>[
      const UiArt("시안 v2 / 도장면",body: false),
      UiCard("자료 정보",<Widget>[
            const UiRow("자료 ID","PROP-002-A"),
            const UiRow("등록자","판매자"),
            const UiRow("등록 시각","11.25 14:30")
          ]),
      const UiNote("현재 최신 시안이에요. 원본 비율을 유지해 확대해요.")
    ]
  );
}
