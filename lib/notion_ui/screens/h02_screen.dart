import 'package:flutter/material.dart';
import '../widgets/ui_kit.dart';

/// H02 · PC · 상품 상세와 옵션
/// 상세 정보와 옵션을 2열로 배치. 좁아지면 세로 화면과 하단 옵션창으로 전환.
class H02Screen extends StatelessWidget {
  const H02Screen({super.key});
  @override
  Widget build(BuildContext context) => UiPage(
    id: "H02", title: "PC · 상품 상세와 옵션", mode: "desktop", action: "",
    children: <Widget>[
      UiDesktopColumns(<Widget>[
            UiStack(<Widget>[
                  const UiBrand(small: false),
                  const UiText("홈",level: 0),
                  const UiText("상품",level: 0),
                  const UiText("내 주문",level: 0),
                  const UiText("마이",level: 0)
                ]),
            UiStack(<Widget>[
                  const UiArt("그림 맞춤 도장 · 상품 사진 준비 중",body: false),
                  const UiText("내 그림을 담는 도장",level: 2),
                  const UiText("준비한 그림과 글씨로 나만의 도장면을 만들어요.",level: 0),
                  UiCard("제작 범위",<Widget>[
                        const UiText("기본 몸체 + 맞춤 고무 도장면",level: 0)
                      ])
                ]),
            UiStack(<Widget>[
                  UiCard("그림 맞춤 도장",<Widget>[
                        const UiRow("기본가","20,000원"),
                        const UiField("잉크","구매 안 함  ⌄"),
                        const UiRow("배송비","2,000원"),
                        const UiRow("합계","22,000원"),
                        const UiButton("주문 정보 입력", secondary: false, disabled: false)
                      ]),
                  const UiNote("자료는 결제 후 소통방에서 접수해요.")
                ])
          ])
    ]
  );
}
