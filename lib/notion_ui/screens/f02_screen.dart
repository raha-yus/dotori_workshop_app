import 'package:flutter/material.dart';
import '../widgets/ui_kit.dart';

/// F02 · 접수 자료 확인
/// 판매자 작업 시작으로 다듬기/구체화 진입.
class F02Screen extends StatelessWidget {
  const F02Screen({super.key});
  @override
  Widget build(BuildContext context) => UiPage(
    id: "F02", title: "접수 자료 확인", mode: "chat", action: "",
    children: <Widget>[
      const UiProgress(<String>["자료 접수","시안 준비","시안 확정","제작 중","완성품 확인","배송 중","도착"],0),
      const UiNote("구매자가 자료를 보냈어요."),
      UiCard("구매자 자료",<Widget>[
            const UiArt("그림 샘플 01",body: false),
            const UiText("도토리 그림을 도장면에 넣어주세요.",level: 0),
            const UiRow("등록 시각","11.25 14:10"),
            const UiButton("작업 시작", secondary: false, disabled: false)
          ]),
      const UiBubble("안녕하세요, 도토리 공방입니다.\n주문에 관해 편하게 말씀해주세요.공방 · 14:20",mine: false)
    ]
  );
}
