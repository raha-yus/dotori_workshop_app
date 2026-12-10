import 'package:flutter/material.dart';
import '../widgets/ui_kit.dart';

/// E14 · 배송 중
/// 타이머·택배 API 자동 갱신 없음. 구매자 수동 확인.
class E14Screen extends StatelessWidget {
  const E14Screen({super.key});
  @override
  Widget build(BuildContext context) => UiPage(
    id: "E14", title: "배송 중", mode: "chat", action: "",
    children: <Widget>[
      const UiProgress(<String>["자료 접수","시안 준비","시안 확정","제작 중","완성품 확인","배송 중","도착"],5),
      const UiNote("도장이 배송 중이에요."),
      UiCard("발송 기록",<Widget>[
            const UiRow("발송 시각","11.25 16:00")
          ]),
      const UiNote("실제 택배 조회는 연결하지 않아요.\n수령했다면 도착 확인을 눌러주세요."),
      const UiButton("도착 확인", secondary: false, disabled: false),
      const UiBubble("안녕하세요, 도토리 공방입니다.\n주문에 관해 편하게 말씀해주세요.공방 · 14:20",mine: false)
    ]
  );
}
