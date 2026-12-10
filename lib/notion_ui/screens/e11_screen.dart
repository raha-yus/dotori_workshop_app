import 'package:flutter/material.dart';
import '../widgets/ui_kit.dart';

/// E11 · 완성품 확인
/// 제작 시안 승인과 별도인 완성품 승인. 질문은 작성창으로 연결.
class E11Screen extends StatelessWidget {
  const E11Screen({super.key});
  @override
  Widget build(BuildContext context) => UiPage(
    id: "E11", title: "완성품 확인", mode: "chat", action: "",
    children: <Widget>[
      const UiProgress(<String>["자료 접수","시안 준비","시안 확정","제작 중","완성품 확인","배송 중","도착"],4),
      const UiNote("완성된 도장을 확인해주세요."),
      UiCard("완성품 v1",<Widget>[
            const UiArt("완성품 사진 준비 중",body: true),
            const UiText("날인과 조립 검수를 마쳤어요.",level: 0),
            const UiButton("완성품 확정", secondary: false, disabled: false),
            const UiButton("질문하기", secondary: true, disabled: false)
          ]),
      const UiBubble("안녕하세요, 도토리 공방입니다.\n주문에 관해 편하게 말씀해주세요.공방 · 14:20",mine: false)
    ]
  );
}
