import 'package:flutter/material.dart';
import '../widgets/ui_kit.dart';

/// E01 · 자료 올리기
/// 파일은 선택만으로 전송되지 않는다. 일반 상품에는 이 단계 없음.
class E01Screen extends StatelessWidget {
  const E01Screen({super.key});
  @override
  Widget build(BuildContext context) => UiPage(
    id: "E01", title: "자료 올리기", mode: "chat", action: "자료 올리기",
    children: <Widget>[
      const UiProgress(<String>["자료 접수","시안 준비","시안 확정","제작 중","완성품 확인","배송 중","도착"],0),
      const UiNote("샘플 자료와 설명을 올려주세요."),
      UiCard("제작 자료",<Widget>[
            const UiButton("내장 샘플 선택", secondary: true, disabled: false),
            const UiField("요청 설명","도토리 그림을 도장면에 넣고 싶어요.")
          ]),
      const UiBubble("안녕하세요, 도토리 공방입니다.\n주문에 관해 편하게 말씀해주세요.공방 · 14:20",mine: false)
    ]
  );
}
