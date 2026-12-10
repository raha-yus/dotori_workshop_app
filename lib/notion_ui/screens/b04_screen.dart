import 'package:flutter/material.dart';
import '../widgets/ui_kit.dart';

/// B04 · 그림 맞춤 도장
/// 상품별 상세 페이지. 할인·리뷰·포인트·장바구니는 추가하지 않는다.
class B04Screen extends StatelessWidget {
  const B04Screen({super.key});
  @override
  Widget build(BuildContext context) => UiPage(
    id: "B04", title: "그림 맞춤 도장", mode: "page", action: "구매하기",
    children: <Widget>[
      const UiArt("실물 상품 사진 준비 중",body: false),
      const UiText("DOTORI GONGBANG",level: -1),
      const UiText("그림 맞춤 도장",level: 2),
      const UiText("20,000원",level: 2),
      const UiRow("도장면 지름","4.5cm 고정"),
      const UiText("내 그림과 글씨를 도장에 담아요.",level: 0),
      UiCard("제작 범위",<Widget>[
            const UiText("기본 몸체 + 맞춤 고무 도장면",level: 0)
          ]),
      const UiNote("자료와 설명은 주문 후 제작 소통방에서 접수해요.")
    ]
  );
}
