import 'package:flutter/material.dart';
import '../widgets/ui_kit.dart';

/// E06 · DIY 시안 선택
/// DIY는 몸체와 도장면을 한 세트로 승인.
class E06Screen extends StatelessWidget {
  const E06Screen({super.key});
  @override
  Widget build(BuildContext context) => UiPage(
    id: "E06", title: "DIY 시안 선택", mode: "chat", action: "",
    children: <Widget>[
      const UiProgress(<String>["자료 접수","시안 준비","시안 확정","제작 중","완성품 확인","배송 중","도착"],2),
      const UiNote("몸체와 도장면을 함께 확인해주세요."),
      UiCard("DIY 세트 A · v2",<Widget>[
            UiGrid(<Widget>[
                  const UiArt("몸체 도안",body: true),
                  const UiArt("도장면 도안",body: false)
                ]),
            const UiText("완만한 도토리 몸체와 그림 도장면",level: 0),
            const UiButton("세트 A 선택", secondary: false, disabled: false),
            const UiButton("수정 요청", secondary: true, disabled: false)
          ]),
      const UiBubble("안녕하세요, 도토리 공방입니다.\n주문에 관해 편하게 말씀해주세요.공방 · 14:20",mine: false)
    ]
  );
}
