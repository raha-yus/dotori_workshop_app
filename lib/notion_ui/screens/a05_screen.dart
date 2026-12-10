import 'package:flutter/material.dart';
import '../widgets/ui_kit.dart';

/// A05 · 역할 전환
/// 역할 전환을 명확히 보여주는 추가 확인창.
class A05Screen extends StatelessWidget {
  const A05Screen({super.key});
  @override
  Widget build(BuildContext context) => UiPage(
    id: "A05", title: "역할 전환", mode: "dialog", action: "",
    children: <Widget>[
      UiCard("판매자로 전환할까요?",<Widget>[
            const UiText("현재 주문·파일·대화는 그대로 유지돼요.",level: 0)
          ]),
      const UiButton("판매자로 전환", secondary: false, disabled: false),
      const UiButton("구매자로 계속하기", secondary: true, disabled: false)
    ]
  );
}
