import 'package:flutter/material.dart';
import '../widgets/ui_kit.dart';

/// F11 · 판매자 배송 현황
/// 판매자 화면에서 도착 처리 불가.
class F11Screen extends StatelessWidget {
  const F11Screen({super.key});
  @override
  Widget build(BuildContext context) => UiPage(
    id: "F11", title: "판매자 배송 현황", mode: "chat", action: "",
    children: <Widget>[
      const UiProgress(<String>["자료 접수","시안 준비","시안 확정","제작 중","완성품 확인","배송 중","도착"],5),
      const UiNote("배송 중 · 구매자의 수령 확인 대기"),
      UiCard("발송 완료",<Widget>[
            const UiRow("발송 시각","11.25 16:00"),
            const UiButton("발송 처리 완료", secondary: false, disabled: true)
          ]),
      const UiNote("도착 상태는 구매자의 도착 확인 후 변경돼요."),
      const UiBubble("안녕하세요, 도토리 공방입니다.\n주문에 관해 편하게 말씀해주세요.공방 · 14:20",mine: false)
    ]
  );
}
