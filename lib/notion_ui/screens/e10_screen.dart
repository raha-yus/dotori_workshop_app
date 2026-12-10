import 'package:flutter/material.dart';
import '../widgets/ui_kit.dart';

/// E10 · 제작 중
/// 시안 확정 완료. 변경 문의로 승인 기록을 자동 교체하지 않는다.
class E10Screen extends StatelessWidget {
  const E10Screen({super.key});
  @override
  Widget build(BuildContext context) => UiPage(
    id: "E10", title: "제작 중", mode: "chat", action: "",
    children: <Widget>[
      const UiProgress(<String>["자료 접수","시안 준비","시안 확정","제작 중","완성품 확인","배송 중","도착"],3),
      const UiNote("판매자가 물품을 제작 중입니다."),
      UiCard("확정 시안 v2 · A",<Widget>[
            const UiArt("제작 기준 자료",body: false),
            const UiRow("확정자","테스트 구매자"),
            const UiRow("확정 시각","11.25 14:40")
          ]),
      const UiNote("변경이 필요하면 대화로 문의해주세요."),
      const UiBubble("안녕하세요, 도토리 공방입니다.\n주문에 관해 편하게 말씀해주세요.공방 · 14:20",mine: false)
    ]
  );
}
