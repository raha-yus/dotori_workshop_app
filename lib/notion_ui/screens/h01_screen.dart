import 'package:flutter/material.dart';
import '../widgets/ui_kit.dart';

/// H01 · PC · 주문과 소통방
/// 넓은 화면은 탐색·주문 목록·소통방 3열. 같은 공통 컴포넌트를 재배치한다.
class H01Screen extends StatelessWidget {
  const H01Screen({super.key});
  @override
  Widget build(BuildContext context) => UiPage(
    id: "H01", title: "PC · 주문과 소통방", mode: "desktop", action: "",
    children: <Widget>[
      UiDesktopColumns(<Widget>[
            UiStack(<Widget>[
                  const UiBrand(small: false),
                  const UiText("판매자",level: 3),
                  const UiText("주문 관리",level: 0),
                  const UiText("제작 소통방",level: 0),
                  const UiText("역할 전환",level: 0)
                ]),
            UiStack(<Widget>[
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
                ]),
            UiStack(<Widget>[
                  const UiProgress(<String>["자료 접수","시안 준비","시안 확정","제작 중","완성품 확인","배송 중","도착"],2),
                  const UiNote("최신 시안 v2를 확인 중이에요."),
                  UiCard("시안 v2 · A",<Widget>[
                        const UiArt("확정 대기 자료",body: false),
                        const UiButton("수정 시안 등록", secondary: true, disabled: false)
                      ]),
                  const UiBubble("안녕하세요, 도토리 공방입니다.\n주문에 관해 편하게 말씀해주세요.공방 · 14:20",mine: false)
                ])
          ])
    ]
  );
}
