import 'package:flutter/material.dart';
import '../widgets/ui_kit.dart';

/// F01 · 판매자 주문 관리
/// 판매자 담당 전체 주문과 상태 필터. 새 메시지 뱃지 제공.
class F01Screen extends StatelessWidget {
  const F01Screen({super.key});
  @override
  Widget build(BuildContext context) => UiPage(
    id: "F01", title: "판매자 주문 관리", mode: "page", action: "",
    children: <Widget>[
      const UiNote("판매자 체험 중 · 역할 전환은 마이에서 할 수 있어요."),
      const UiTabs(<String>["전체","접수","확정 대기","제작 중"], orderFilterScreenId: "F01"),
      UiCard("그림 맞춤 도장",<Widget>[
            const UiBadge("자료 접수"),
            const UiRow("주문번호","DT-001"),
            const UiRow("주문일","2026.11.25"),
            const UiRow("배송비 포함","22,000원"),
            const UiButton("제작 소통방 열기", secondary: true, disabled: false)
          ]),
      UiCard("일반 도장",<Widget>[
            const UiBadge("제작 대기"),
            const UiRow("주문번호","DT-002"),
            const UiRow("주문일","2026.11.25"),
            const UiRow("배송비 포함","17,000원"),
            const UiButton("제작 소통방 열기", secondary: true, disabled: false)
          ]),
      UiCard("전체 DIY 맞춤 도장",<Widget>[
            const UiBadge("시안 확인 중"),
            const UiRow("주문번호","DT-003"),
            const UiRow("주문일","2026.11.25"),
            const UiRow("배송비 포함","32,000원"),
            const UiButton("제작 소통방 열기", secondary: true, disabled: false)
          ])
    ]
  );
}