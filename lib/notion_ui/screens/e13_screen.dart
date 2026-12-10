import 'package:flutter/material.dart';
import '../widgets/ui_kit.dart';

/// E13 · 발송 대기
/// 승인과 발송 사이 별도 상태. 구매자 발송 버튼 없음.
class E13Screen extends StatelessWidget {
  const E13Screen({super.key});
  @override
  Widget build(BuildContext context) => UiPage(
    id: "E13", title: "발송 대기", mode: "chat", action: "",
    children: <Widget>[
      const UiProgress(<String>["자료 접수","시안 준비","시안 확정","제작 중","완성품 확인","배송 중","도착"],4),
      const UiNote("완성품 확인 완료 · 발송 대기"),
      UiCard("완성품 v1 승인 완료",<Widget>[
            const UiRow("승인 시각","11.25 15:00")
          ]),
      const UiNote("공방에서 발송 처리하면 배송 중으로 변경돼요."),
      const UiBubble("안녕하세요, 도토리 공방입니다.\n주문에 관해 편하게 말씀해주세요.공방 · 14:20",mine: false)
    ]
  );
}
