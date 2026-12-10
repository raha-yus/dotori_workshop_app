import 'package:flutter/material.dart';
import '../widgets/ui_kit.dart';

/// A04 · 마이
/// 내 주문·역할 전환·체험 안내 진입점.
class A04Screen extends StatelessWidget {
  const A04Screen({super.key});
  @override
  Widget build(BuildContext context) => UiPage(
    id: "A04", title: "마이", mode: "page", action: "",
    children: <Widget>[
      UiCard("테스트 구매자",<Widget>[
            const UiText("구매자 체험 중",level: 0)
          ]),
      UiCard("이용 메뉴",<Widget>[
            const UiRow("내 주문","›"),
            const UiRow("역할 전환","›"),
            const UiRow("공방 이용 안내","›")
          ]),
      const UiNote("기록은 현재 실행 중에만 유지돼요.")
    ]
  );
}
