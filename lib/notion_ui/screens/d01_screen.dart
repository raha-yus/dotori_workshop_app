import 'package:flutter/material.dart';
import '../widgets/ui_kit.dart';

/// D01 · 내 주문
/// 현재 상태·날짜·상품·금액·새 메시지 표시. 두 번째 주문도 배송 포함 금액 정확히 표기.
class D01Screen extends StatelessWidget {
  const D01Screen({super.key});
  @override
  Widget build(BuildContext context) => UiPage(
    id: "D01", title: "내 주문", mode: "page", action: "",
    children: <Widget>[
      const UiTabs(<String>["전체","진행 중","도착"], orderFilterScreenId: "D01"),
      UiCard("그림 맞춤 도장",<Widget>[
            const UiBadge("시안 확인 중"),
            const UiRow("주문번호","DT-001"),
            const UiRow("주문일","2026.11.25"),
            const UiRow("배송비 포함","22,000원"),
            const UiButton("제작 소통방 열기", secondary: true, disabled: false)
          ]),
      UiCard("일반 도장",<Widget>[
            const UiBadge("제작 중"),
            const UiRow("주문번호","DT-002"),
            const UiRow("주문일","2026.11.25"),
            const UiRow("배송비 포함","17,000원"),
            const UiButton("제작 소통방 열기", secondary: true, disabled: false)
          ])
    ]
  );
}