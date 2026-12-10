import 'package:flutter/material.dart';
import '../widgets/ui_kit.dart';

/// C05 · 결제 실패
/// 결제 입력값 유지. 실패를 완료로 처리하지 않는다.
class C05Screen extends StatelessWidget {
  const C05Screen({super.key});
  @override
  Widget build(BuildContext context) => UiPage(
    id: "C05", title: "결제 실패", mode: "page", action: "다시 시도",
    children: <Widget>[
      UiCard("모의 결제를 완료하지 못했어요",<Widget>[
            const UiText("주문과 소통방은 생성되지 않았어요.\n입력한 내용으로 다시 시도할 수 있어요.",level: 0)
          ]),
      const UiRow("결제 예정 금액","22,000원")
    ]
  );
}
