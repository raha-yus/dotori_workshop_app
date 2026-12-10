import 'package:flutter/material.dart';
import '../widgets/ui_kit.dart';

/// E05 · 시안 선택
/// 후보 단일 선택 후 확정 재확인. 이전 버전은 확정 불가.
class E05Screen extends StatelessWidget {
  const E05Screen({super.key});
  @override
  Widget build(BuildContext context) => UiPage(
    id: "E05", title: "시안 선택", mode: "chat", action: "",
    children: <Widget>[
      const UiProgress(<String>["자료 접수","시안 준비","시안 확정","제작 중","완성품 확인","배송 중","도착"],2),
      const UiNote("원하는 시안을 선택해주세요."),
      UiCard("시안 v2 · 최신",<Widget>[
            UiGrid(<Widget>[
                  const UiArt("A · 선택됨",body: false),
                  const UiArt("B · 선택하기",body: false)
                ]),
            const UiButton("선택 시안 크게 보기", secondary: true, disabled: false),
            const UiButton("이 시안으로 확정", secondary: false, disabled: false),
            const UiButton("수정 요청", secondary: true, disabled: false)
          ]),
      const UiBubble("안녕하세요, 도토리 공방입니다.\n주문에 관해 편하게 말씀해주세요.공방 · 14:20",mine: false)
    ]
  );
}
