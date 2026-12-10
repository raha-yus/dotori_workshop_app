import 'package:flutter/material.dart';
import '../widgets/ui_kit.dart';

/// E08 · 수정 요청 작성
/// 버튼은 초안만 삽입. 구체 내용 입력 후 전송하며 단계 유지.
class E08Screen extends StatelessWidget {
  const E08Screen({super.key});
  @override
  Widget build(BuildContext context) => UiPage(
    id: "E08", title: "수정 요청 작성", mode: "chat", action: "수정 내용 전송",
    children: <Widget>[
      const UiProgress(<String>["자료 접수","시안 준비","시안 확정","제작 중","완성품 확인","배송 중","도착"],2),
      const UiNote("수정할 내용을 적어 보내주세요."),
      UiCard("시안 v2 · A",<Widget>[
            const UiArt("현재 시안",body: false)
          ]),
      const UiBubble("수정부분 문의 하기\n도토리 외곽선을 조금 더 두껍게 해주세요.작성 중 · 아직 전송되지 않음",mine: true),
      const UiBubble("안녕하세요, 도토리 공방입니다.\n주문에 관해 편하게 말씀해주세요.공방 · 14:20",mine: false)
    ]
  );
}
