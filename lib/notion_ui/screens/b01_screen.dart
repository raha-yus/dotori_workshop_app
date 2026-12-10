import 'package:flutter/material.dart';
import '../widgets/ui_kit.dart';

/// B01 · 홈
/// 기존 로고가 중심. 공방 그림은 홈 배너 1곳만 사용.
class B01Screen extends StatelessWidget {
  const B01Screen({super.key});
  @override
  Widget build(BuildContext context) => UiPage(
    id: "B01", title: "홈", mode: "page", action: "",
    children: <Widget>[
      const UiBrand(small: false),
      const UiWorkshop(),
      const UiText("작은 도장, 나만의 이야기",level: 2),
      const UiText("원하는 맞춤 범위를 골라보세요.",level: 0),
      UiCard("일반 도장",<Widget>[
            const UiRow("준비된 디자인으로 간편하게","15,000원")
          ]),
      UiCard("그림 맞춤 도장",<Widget>[
            const UiRow("내 그림과 글씨를 담아","20,000원")
          ]),
      UiCard("전체 DIY 맞춤 도장",<Widget>[
            const UiRow("몸체부터 도장면까지","30,000원")
          ])
    ]
  );
}
