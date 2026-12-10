import 'package:flutter/material.dart';
import '../widgets/ui_kit.dart';

/// F08 · 완성품 승인 대기
/// 고객 승인 전 발송 차단.
class F08Screen extends StatelessWidget {
  const F08Screen({super.key});
  @override
  Widget build(BuildContext context) => UiPage(
    id: "F08", title: "완성품 승인 대기", mode: "chat", action: "",
    children: <Widget>[
      const UiProgress(<String>["자료 접수","시안 준비","시안 확정","제작 중","완성품 확인","배송 중","도착"],4),
      const UiNote("구매자가 완성품을 확인하고 있어요."),
      UiCard("완성품 v1",<Widget>[
            const UiArt("확인 요청한 완성품",body: true),
            const UiButton("승인 후 발송할 수 있어요", secondary: false, disabled: true)
          ]),
      const UiButton("완성품 수정본 등록", secondary: true, disabled: false),
      const UiBubble("안녕하세요, 도토리 공방입니다.\n주문에 관해 편하게 말씀해주세요.공방 · 14:20",mine: false)
    ]
  );
}
