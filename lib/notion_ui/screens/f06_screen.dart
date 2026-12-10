import 'package:flutter/material.dart';
import '../widgets/ui_kit.dart';

/// F06 · 제작 관리
/// 확정 자료 자동 표시. 일반 상품은 선택 디자인을 표시.
class F06Screen extends StatelessWidget {
  const F06Screen({super.key});
  @override
  Widget build(BuildContext context) => UiPage(
    id: "F06", title: "제작 관리", mode: "chat", action: "",
    children: <Widget>[
      const UiProgress(<String>["자료 접수","시안 준비","시안 확정","제작 중","완성품 확인","배송 중","도착"],3),
      const UiNote("확정된 자료로 제작해주세요."),
      UiCard("확정 시안 v2 · A",<Widget>[
            const UiArt("제작 기준 자료",body: false),
            const UiRow("확정자","테스트 구매자"),
            const UiRow("확정 시각","11.25 14:40")
          ]),
      const UiButton("완성품 등록", secondary: false, disabled: false),
      const UiBubble("안녕하세요, 도토리 공방입니다.\n주문에 관해 편하게 말씀해주세요.공방 · 14:20",mine: false)
    ]
  );
}
