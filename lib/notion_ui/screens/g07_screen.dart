import 'package:flutter/material.dart';
import '../widgets/ui_kit.dart';

/// G07 · 취소된 주문
/// 취소 상태에서도 자료·대화·결제 이력 보관.
class G07Screen extends StatelessWidget {
  const G07Screen({super.key});
  @override
  Widget build(BuildContext context) => UiPage(
    id: "G07", title: "취소된 주문", mode: "page", action: "",
    children: <Widget>[
      UiCard("모의 취소 완료",<Widget>[
            const UiRow("주문번호","DT-001"),
            const UiRow("모의 결제 기록","22,000원"),
            const UiText("제작 불가 안내 후 고객과 협의해 취소했어요.",level: 0),
            const UiButton("제작·발송할 수 없어요", secondary: false, disabled: true)
          ]),
      const UiButton("대화·자료 보기", secondary: true, disabled: false),
      const UiNote("실제 결제·환불은 발생하지 않아요.")
    ]
  );
}
