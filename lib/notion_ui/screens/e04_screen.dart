import 'package:flutter/material.dart';
import '../widgets/ui_kit.dart';

/// E04 · 시안 준비 중
/// 다듬기/구체화 대기. 구매자에게 상태 변경 버튼 없음.
class E04Screen extends StatelessWidget {
  const E04Screen({super.key});
  @override
  Widget build(BuildContext context) => UiPage(
    id: "E04", title: "시안 준비 중", mode: "chat", action: "",
    children: <Widget>[
      const UiProgress(<String>["자료 접수","시안 준비","시안 확정","제작 중","완성품 확인","배송 중","도착"],1),
      const UiNote("작가님이 파일을 다듬고 있어요."),
      UiCard("접수된 자료",<Widget>[
            const UiRow("그림 샘플 01","확인됨")
          ]),
      const UiNote("추가 커스텀 주문은 “작가님이 시안을 만들고 있어요!”로 안내해요."),
      const UiBubble("안녕하세요, 도토리 공방입니다.\n주문에 관해 편하게 말씀해주세요.공방 · 14:20",mine: false)
    ]
  );
}
