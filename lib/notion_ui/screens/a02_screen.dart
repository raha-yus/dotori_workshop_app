import 'package:flutter/material.dart';
import '../widgets/ui_kit.dart';

/// A02 · 역할 선택
/// 테스트 역할을 선택한다. 실제 인증 아님.
class A02Screen extends StatelessWidget {
  const A02Screen({super.key});
  @override
  Widget build(BuildContext context) => UiPage(
    id: "A02", title: "역할 선택", mode: "page", action: "",
    children: <Widget>[
      const UiBrand(small: true),
      const UiText("어떤 역할로 시작할까요?",level: 2),
      UiCard("구매자",<Widget>[
            const UiText("상품 주문과 시안 확인을 체험해요.",level: 0),
            const UiButton("구매자로 시작", secondary: false, disabled: false)
          ]),
      UiCard("판매자",<Widget>[
            const UiText("자료 확인부터 제작·발송까지 관리해요.",level: 0),
            const UiButton("판매자로 시작", secondary: true, disabled: false)
          ]),
      const UiNote("역할을 바꿔도 같은 주문과 대화가 유지돼요.")
    ]
  );
}
