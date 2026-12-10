import 'package:flutter/material.dart';
import '../widgets/ui_kit.dart';

/// F05 · 구매자 확정 대기
/// 판매자에게 구매자 확정 버튼 노출하지 않음.
class F05Screen extends StatelessWidget {
  const F05Screen({super.key});
  @override
  Widget build(BuildContext context) => UiPage(
    id: "F05", title: "구매자 확정 대기", mode: "chat", action: "",
    children: <Widget>[
      const UiProgress(<String>["자료 접수","시안 준비","시안 확정","제작 중","완성품 확인","배송 중","도착"],2),
      const UiNote("구매자의 시안 확인을 기다리고 있어요."),
      UiCard("시안 v2 · 최신",<Widget>[
            const UiArt("등록된 후보 A",body: false),
            const UiButton("구매자만 확정할 수 있어요", secondary: false, disabled: true)
          ]),
      const UiButton("수정 시안 새로 올리기", secondary: true, disabled: false),
      const UiBubble("안녕하세요, 도토리 공방입니다.\n주문에 관해 편하게 말씀해주세요.공방 · 14:20",mine: false)
    ]
  );
}
