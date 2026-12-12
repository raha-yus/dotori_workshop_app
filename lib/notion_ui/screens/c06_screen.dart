import 'package:flutter/material.dart';
import '../widgets/ui_kit.dart';

/// C06 · 주문 완료
/// 일회 생성 후 소통방 진입하는 전환 화면. 일반은 제작 대기 안내.
class C06Screen extends StatelessWidget {
  const C06Screen({super.key});
  @override
  Widget build(BuildContext context) => UiPage(
    id: "C06", title: "주문 완료", mode: "page", action: "제작 소통방으로",
    children: <Widget>[
      UiCenter(<Widget>[
            const UiBadge("✓ 완료"),
            const UiText("주문이 접수됐어요",level: 2),
            const UiText("이제 공방과 함께 도장을 만들어봐요.",level: 0)
          ]),
      UiCard("그림 맞춤 도장",<Widget>[
            UiRow("주문번호", preview.completedOrderId ?? "주문 정보를 찾을 수 없어요."),
            const UiRow("모의 결제 금액","22,000원")
          ]),
      const UiNote("소통방에서 샘플 자료와 설명을 올려주세요.")
    ]
  );
}