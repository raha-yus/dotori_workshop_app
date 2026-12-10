import 'package:flutter/material.dart';
import '../widgets/ui_kit.dart';

/// A01 · 시작하기
/// 최초 진입. 모의 체험과 기록 초기화 조건을 안내한다.
class A01Screen extends StatelessWidget {
  const A01Screen({super.key});
  @override
  Widget build(BuildContext context) => UiPage(
    id: "A01", title: "시작하기", mode: "page", action: "체험 시작",
    children: <Widget>[
      const UiBrand(small: false),
      const UiText("나만의 취향을 담는\n작은 공방",level: 2),
      const UiText("그림과 형태를 담아 만드는\n나만의 도장을 만나보세요.",level: 0),
      const UiNote("모의 제작 체험 앱입니다.\n종료하거나 새로고침하면 기록이 초기화돼요.")
    ]
  );
}
