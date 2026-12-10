import 'package:flutter/material.dart';
import '../widgets/ui_kit.dart';

/// F12 · 제작 불가·대안 안내
/// 기획서 모의 운영안. 자동 취소·실환불 없음.
class F12Screen extends StatelessWidget {
  const F12Screen({super.key});
  @override
  Widget build(BuildContext context) => UiPage(
    id: "F12", title: "제작 불가·대안 안내", mode: "page", action: "",
    children: <Widget>[
      const UiNote("제작 전 자료 검토 단계에서만 처리해요."),
      const UiField("제작이 어려운 부분","꼭지가 너무 얇아 파손 우려가 있어요."),
      const UiField("단순화 대안","꼭지를 두껍게 연결한 형태로 제안드려요."),
      const UiButton("대안 안내 보내기", secondary: false, disabled: false),
      const UiButton("협의 후 모의 취소", secondary: true, disabled: false),
      const UiNote("불가 사유와 고객 의사를 대화에 기록해요.")
    ]
  );
}
