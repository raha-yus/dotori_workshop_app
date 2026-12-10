import 'package:flutter/material.dart';
import '../widgets/ui_kit.dart';

/// D02 · 주문 상세
/// 목록과 소통방 사이 주문 요약·상태 이력 확인용 추가 화면.
class D02Screen extends StatelessWidget {
  const D02Screen({super.key});
  @override
  Widget build(BuildContext context) => UiPage(
    id: "D02", title: "주문 상세", mode: "page", action: "제작 소통방 열기",
    children: <Widget>[
      UiCard("그림 맞춤 도장",<Widget>[
            const UiBadge("시안 확인 중"),
            const UiRow("주문번호","DT-001"),
            const UiRow("주문일","2026.11.25"),
            const UiRow("배송비 포함","22,000원"),
            const UiButton("제작 소통방 열기", secondary: true, disabled: false)
          ]),
      UiCard("선택한 옵션",<Widget>[
            const UiRow("잉크","구매 안 함"),
            const UiRow("도장면","4.5cm 고정")
          ]),
      UiCard("배송 정보",<Widget>[
            const UiText("테스트 구매자 · 010-0000-0000\n테스트시 공방로 1 · 101호",level: 0)
          ]),
      UiCard("주문 기록",<Widget>[
            const UiRow("모의 결제 완료","11.25 14:00"),
            const UiRow("자료 접수","11.25 14:10")
          ])
    ]
  );
}
