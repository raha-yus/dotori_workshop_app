import 'package:flutter/material.dart';
import '../widgets/ui_kit.dart';

/// B07 · 일반 도장 옵션
/// 아래에서 열리는 옵션창. 금액은 배송비 포함·잉크 미포함.
class B07Screen extends StatelessWidget {
  const B07Screen({super.key});
  @override
  Widget build(BuildContext context) => UiPage(
    id: "B07", title: "일반 도장 옵션", mode: "sheet", action: "주문 정보 입력",
    children: <Widget>[
      const UiField("디자인","선생님 확인  ⌄"),
      const UiField("잉크","구매 안 함  ⌄"),
      const UiRow("도장면","4.5cm / 수량 1개"),
      const UiRow("배송비","2,000원"),
      const UiRow("합계","17,000원"),
      const UiNote("선택 항목을 누르면 목록이 펼쳐져요.")
    ]
  );
}
