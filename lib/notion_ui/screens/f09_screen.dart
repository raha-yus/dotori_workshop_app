import 'package:flutter/material.dart';
import '../widgets/ui_kit.dart';

/// F09 · 발송 처리
/// 판매자 발송 액션으로만 배송 중 변경·발송 시각 기록.
class F09Screen extends StatelessWidget {
  const F09Screen({super.key});
  @override
  Widget build(BuildContext context) => UiPage(
    id: "F09", title: "발송 처리", mode: "chat", action: "",
    children: <Widget>[
      const UiProgress(<String>["자료 접수","시안 준비","시안 확정","제작 중","완성품 확인","배송 중","도착"],4),
      const UiNote("구매자의 완성품 승인이 완료됐어요."),
      UiCard("발송 준비",<Widget>[
            const UiRow("완성품","v1 · 승인 완료"),
            const UiRow("받는 사람","테스트 구매자"),
            const UiText("테스트시 공방로 1 · 101호",level: 0),
            const UiButton("발송하기", secondary: false, disabled: false)
          ]),
      const UiBubble("안녕하세요, 도토리 공방입니다.\n주문에 관해 편하게 말씀해주세요.공방 · 14:20",mine: false)
    ]
  );
}
