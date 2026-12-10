import 'package:flutter/material.dart';
import '../widgets/ui_kit.dart';

/// E15 · 도착 확인
/// 실수로 누르는 것을 막기 위한 추가 확인창.
class E15Screen extends StatelessWidget {
  const E15Screen({super.key});
  @override
  Widget build(BuildContext context) => UiPage(
    id: "E15", title: "도착 확인", mode: "dialog", action: "",
    children: <Widget>[
      UiCard("도장을 받으셨나요?",<Widget>[
            const UiText("수령 확인 후 주문이 도착 상태가 돼요.\n이후에도 대화와 제작 기록을 볼 수 있어요.",level: 0)
          ]),
      const UiButton("네, 받았어요", secondary: false, disabled: false),
      const UiButton("아직 받지 못했어요", secondary: true, disabled: false)
    ]
  );
}
