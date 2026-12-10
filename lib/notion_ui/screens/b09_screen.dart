import 'package:flutter/material.dart';
import '../widgets/ui_kit.dart';

/// B09 · 전체 DIY 옵션
/// 아래에서 열리는 옵션창. 금액은 배송비 포함·잉크 미포함.
class B09Screen extends StatelessWidget {
  const B09Screen({super.key});
  @override
  Widget build(BuildContext context) => UiPage(
    id: "B09", title: "전체 DIY 옵션", mode: "sheet", action: "주문 정보 입력",
    children: <Widget>[
      const UiField("도안 준비 상태","도안 있음  ⌄"),
      const UiField("잉크","구매 안 함  ⌄"),
      const UiRow("도장면","4.5cm / 수량 1개"),
      const UiRow("배송비","2,000원"),
      const UiRow("합계","32,000원"),
      const UiNote("선택 항목을 누르면 목록이 펼쳐져요.")
    ]
  );
}
