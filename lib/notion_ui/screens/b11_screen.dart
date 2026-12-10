import 'package:flutter/material.dart';
import '../widgets/ui_kit.dart';

/// B11 · 필수 옵션 확인
/// 필수 선택 누락 시 결제 이동 차단.
class B11Screen extends StatelessWidget {
  const B11Screen({super.key});
  @override
  Widget build(BuildContext context) => UiPage(
    id: "B11", title: "필수 옵션 확인", mode: "sheet", action: "선택을 완료해주세요",
    children: <Widget>[
      const UiField("디자인","선택해주세요  ⌄"),
      const UiText("디자인을 선택해주세요.", level: -1),
      const UiField("잉크","선택해주세요  ⌄"),
      const UiText("잉크 구매 여부를 선택해주세요.", level: -1),
      const UiNote("필수 옵션을 선택하면 주문할 수 있어요.")
    ]
  );
}
