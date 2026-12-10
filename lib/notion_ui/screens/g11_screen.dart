import 'package:flutter/material.dart';
import '../widgets/ui_kit.dart';

/// G11 · 메시지 전송 실패
/// 전송 실패 재시도. 시안 수정 요청·질문에도 동일 적용.
class G11Screen extends StatelessWidget {
  const G11Screen({super.key});
  @override
  Widget build(BuildContext context) => UiPage(
    id: "G11", title: "메시지 전송 실패", mode: "chat", action: "",
    children: <Widget>[
      const UiBubble("외곽선을 조금 더 두껍게 해주세요.전송 실패 · 상대에게 표시되지 않음",mine: true),
      const UiButton("메시지 다시 보내기", secondary: true, disabled: false),
      const UiNote("작성한 메시지는 유지돼요. 주문 단계는 바뀌지 않아요.")
    ]
  );
}
