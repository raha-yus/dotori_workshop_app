import 'package:flutter/material.dart';
import '../widgets/ui_kit.dart';

/// F10 · 발송 확인
/// 발송 전 마지막 확인창. 반복 호출 시 중복 기록 금지.
class F10Screen extends StatelessWidget {
  const F10Screen({super.key});
  @override
  Widget build(BuildContext context) => UiPage(
    id: "F10", title: "발송 확인", mode: "dialog", action: "",
    children: <Widget>[
      UiCard("발송 처리할까요?",<Widget>[
            const UiText("처리하면 구매자에게 배송 중으로 표시돼요.",level: 0)
          ]),
      const UiRow("주문번호","DT-001"),
      const UiButton("발송 완료로 처리", secondary: false, disabled: false),
      const UiButton("돌아가기", secondary: true, disabled: false)
    ]
  );
}
