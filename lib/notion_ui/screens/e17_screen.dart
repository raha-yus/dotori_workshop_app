import 'package:flutter/material.dart';
import '../widgets/ui_kit.dart';

/// E17 · 일반 도장 소통방
/// 일반 전용 5단계 진행표. 완성품 확인은 동일하게 제공.
class E17Screen extends StatelessWidget {
  const E17Screen({super.key});
  @override
  Widget build(BuildContext context) => UiPage(
    id: "E17", title: "일반 도장 소통방", mode: "chat", action: "",
    children: <Widget>[
      const UiProgress(<String>["제작 대기","제작 중","완성품 확인","배송 중","도착"],0),
      const UiNote("일반 도장 · 제작 대기"),
      UiCard("선택 디자인",<Widget>[
            const UiRow("디자인","선생님 확인"),
            const UiRow("도장면","4.5cm")
          ]),
      const UiNote("준비된 디자인으로 제작해요. 자료 접수와 시안 확정 단계가 없어요."),
      const UiBubble("안녕하세요, 도토리 공방입니다.\n주문에 관해 편하게 말씀해주세요.공방 · 14:20",mine: false)
    ]
  );
}
