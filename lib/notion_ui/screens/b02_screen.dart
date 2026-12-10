import 'package:flutter/material.dart';
import '../widgets/ui_kit.dart';

/// B02 · 상품
/// 3상품 목록. 상품 사진 미확정은 명시적 자리표시자 사용.
class B02Screen extends StatelessWidget {
  const B02Screen({super.key});
  @override
  Widget build(BuildContext context) => UiPage(
    id: "B02", title: "상품", mode: "page", action: "",
    children: <Widget>[
      const UiTabs(<String>["전체","일반","그림 맞춤","DIY"]),
      UiCard("일반 도장",<Widget>[
            const UiArt("상품 이미지 준비 중",body: false),
            const UiRow("기본가","15,000원")
          ]),
      UiCard("그림 맞춤 도장",<Widget>[
            const UiRow("기본가","20,000원")
          ]),
      UiCard("전체 DIY 맞춤 도장",<Widget>[
            const UiRow("기본가","30,000원")
          ]),
      const UiNote("대표 상품 사진과 4종 도안은 확정 자료로 교체해요.")
    ]
  );
}
