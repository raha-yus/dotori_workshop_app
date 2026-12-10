import 'package:flutter/material.dart';
import '../widgets/ui_kit.dart';

/// E12 · 완성품 확정 확인
/// 완성품 최신 버전과 승인 기록 저장.
class E12Screen extends StatelessWidget {
  const E12Screen({super.key});
  @override
  Widget build(BuildContext context) => UiPage(
    id: "E12", title: "완성품 확정 확인", mode: "dialog", action: "",
    children: <Widget>[
      const UiArt("완성품 v1",body: true),
      UiCard("완성품을 확정할까요?",<Widget>[
            const UiText("확정 후 공방의 발송을 기다려요.\n배송 중으로 바로 바뀌지 않아요.",level: 0)
          ]),
      const UiButton("완성품 확정", secondary: false, disabled: false),
      const UiButton("다시 살펴보기", secondary: true, disabled: false)
    ]
  );
}
