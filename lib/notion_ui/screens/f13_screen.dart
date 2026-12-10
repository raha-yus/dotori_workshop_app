import 'package:flutter/material.dart';
import '../widgets/ui_kit.dart';

/// F13 · 모의 취소 확인
/// 취소 후 제작·발송 비활성화. 실제 환불 없음.
class F13Screen extends StatelessWidget {
  const F13Screen({super.key});
  @override
  Widget build(BuildContext context) => UiPage(
    id: "F13", title: "모의 취소 확인", mode: "dialog", action: "",
    children: <Widget>[
      UiCard("이 주문을 모의 취소할까요?",<Widget>[
            const UiText("고객과 협의한 제작 전 취소예요.\n기존 대화와 자료·결제 기록은 남아요.",level: 0)
          ]),
      const UiButton("모의 취소 확정", secondary: false, disabled: false),
      const UiButton("계속 제작 검토", secondary: true, disabled: false)
    ]
  );
}
