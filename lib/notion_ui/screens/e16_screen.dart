import 'package:flutter/material.dart';
import '../widgets/ui_kit.dart';

/// E16 · 수령 완료
/// 자료와 대화 열람·문의 유지. 완료 동작 재실행 차단.
class E16Screen extends StatelessWidget {
  const E16Screen({super.key});
  @override
  Widget build(BuildContext context) => UiPage(
    id: "E16", title: "수령 완료", mode: "chat", action: "",
    children: <Widget>[
      const UiProgress(<String>["자료 접수","시안 준비","시안 확정","제작 중","완성품 확인","배송 중","도착"],6),
      const UiNote("도착 · 소중한 주문 감사합니다."),
      UiCard("수령 완료",<Widget>[
            const UiRow("확인 시각","11.25 17:00"),
            const UiButton("도착 확인 완료", secondary: false, disabled: true)
          ]),
      const UiButton("파일함 열기", secondary: true, disabled: false),
      const UiBubble("안녕하세요, 도토리 공방입니다.\n주문에 관해 편하게 말씀해주세요.공방 · 14:20",mine: false)
    ]
  );
}
