import 'package:flutter/material.dart';
import '../widgets/ui_kit.dart';

/// C03 · 모의 결제
/// 개발용 성공/실패 선택. 실제 결제 수단 입력 없음.
class C03Screen extends StatelessWidget {
  const C03Screen({super.key});
  @override
  Widget build(BuildContext context) => UiPage(
    id: "C03", title: "모의 결제", mode: "page", action: "22,000원 모의 결제",
    children: <Widget>[
      UiCard("주문 내용",<Widget>[
            const UiRow("그림 맞춤 도장","20,000원"),
            const UiRow("잉크","0원"),
            const UiRow("배송비","2,000원"),
            const UiRow("결제 예정 금액","22,000원")
          ]),
      const UiNote("체험용 결제입니다.\n실제 금액이 청구되지 않아요."),
      UiCard("시연 결과 선택",<Widget>[
            const UiTabs(<String>["성공","실패"])
          ])
    ]
  );
}
