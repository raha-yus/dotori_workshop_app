import 'package:flutter/material.dart';
import '../widgets/ui_kit.dart';

/// E03 · 자료 등록 결과
/// 업로드 성공 표시와 상대에게 표시되는 시점을 명시.
class E03Screen extends StatelessWidget {
  const E03Screen({super.key});
  @override
  Widget build(BuildContext context) => UiPage(
    id: "E03", title: "자료 등록 결과", mode: "chat", action: "",
    children: <Widget>[
      const UiProgress(<String>["자료 접수","시안 준비","시안 확정","제작 중","완성품 확인","배송 중","도착"],0),
      const UiNote("자료가 등록됐어요."),
      UiCard("그림 샘플 01",<Widget>[
            const UiArt("시연용 샘플",body: false),
            const UiRow("등록 시각","11.25 14:10")
          ]),
      const UiNote("작가님이 자료를 확인하면 다음 단계로 진행돼요."),
      const UiBubble("안녕하세요, 도토리 공방입니다.\n주문에 관해 편하게 말씀해주세요.공방 · 14:20",mine: false)
    ]
  );
}
