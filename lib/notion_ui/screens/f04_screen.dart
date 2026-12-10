import 'package:flutter/material.dart';
import '../widgets/ui_kit.dart';

/// F04 · DIY 시안 작성
/// 두 자료가 한 세트로 연결. 자료 누락 시 게시 차단.
class F04Screen extends StatelessWidget {
  const F04Screen({super.key});
  @override
  Widget build(BuildContext context) => UiPage(
    id: "F04", title: "DIY 시안 작성", mode: "page", action: "DIY 시안 세트 올리기",
    children: <Widget>[
      const UiNote("판매자 · DIY 세트 A"),
      UiCard("몸체 자료",<Widget>[
            const UiButton("몸체 샘플 선택", secondary: true, disabled: false)
          ]),
      UiCard("도장면 자료",<Widget>[
            const UiButton("도장면 샘플 선택", secondary: true, disabled: false)
          ]),
      const UiField("세트 설명","두꺼운 꼭지를 가진 단순 도토리 몸체"),
      const UiNote("몸체와 도장면 자료를 모두 선택해주세요.")
    ]
  );
}
