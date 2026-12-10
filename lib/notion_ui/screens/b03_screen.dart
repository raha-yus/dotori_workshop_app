import 'package:flutter/material.dart';
import '../widgets/ui_kit.dart';

/// B03 · 일반 도장
/// 상품별 상세 페이지. 할인·리뷰·포인트·장바구니는 추가하지 않는다.
class B03Screen extends StatelessWidget {
  const B03Screen({super.key});
  @override
  Widget build(BuildContext context) => UiPage(
    id: "B03", title: "일반 도장", mode: "page", action: "구매하기",
    children: <Widget>[
      const UiArt("실물 상품 사진 준비 중",body: false),
      const UiText("DOTORI GONGBANG",level: -1),
      const UiText("일반 도장",level: 2),
      const UiText("15,000원",level: 2),
      const UiRow("도장면 지름","4.5cm 고정"),
      const UiText("준비된 4가지 디자인 중 선택해요.",level: 0),
      UiCard("제작 범위",<Widget>[
            const UiText("결혼식 식권 · 선생님 확인 · 칭찬 1 · 칭찬 2",level: 0)
          ]),
      UiGrid(<Widget>[
            const UiArt("식권 도안 예정",body: false),
            const UiArt("확인 도안 예정",body: false),
            const UiArt("칭찬 1 도안 예정",body: false),
            const UiArt("칭찬 2 도안 예정",body: false)
          ])
    ]
  );
}
