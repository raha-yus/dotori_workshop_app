import 'package:flutter/material.dart';
import '../widgets/ui_kit.dart';

/// B05 · 전체 DIY 맞춤 도장
/// 상품별 상세 페이지. 할인·리뷰·포인트·장바구니는 추가하지 않는다.
class B05Screen extends StatelessWidget {
  const B05Screen({super.key});
  @override
  Widget build(BuildContext context) => UiPage(
    id: "B05", title: "전체 DIY 맞춤 도장", mode: "page", action: "구매하기",
    children: <Widget>[
      const UiArt("실물 상품 사진 준비 중",body: false),
      const UiText("DOTORI GONGBANG",level: -1),
      const UiText("전체 DIY 맞춤 도장",level: 2),
      const UiText("30,000원",level: 2),
      const UiRow("도장면 지름","4.5cm 고정"),
      const UiText("몸체와 도장면을 함께 만들어요.",level: 0),
      UiCard("제작 범위",<Widget>[
            const UiText("도안 있음 / 추가 커스텀 필요",level: 0)
          ]),
      const UiNote("자료와 설명은 주문 후 제작 소통방에서 접수해요."),
      const UiButton("DIY 제작 기준 보기", secondary: true, disabled: false)
    ]
  );
}
