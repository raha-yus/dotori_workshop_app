import 'package:flutter/material.dart';
import '../widgets/ui_kit.dart';

/// G08 · 등록 처리 중
/// 파일·시안·완성품 등록 공통 중복 클릭 차단.
class G08Screen extends StatelessWidget {
  const G08Screen({super.key});
  @override
  Widget build(BuildContext context) => UiPage(
    id: "G08", title: "등록 처리 중", mode: "page", action: "",
    children: <Widget>[
      UiCenter(<Widget>[
            const UiLoader(),
            const UiText("자료를 등록하고 있어요",level: 2),
            const UiText("등록이 끝날 때까지 기다려주세요.",level: 0)
          ]),
      const UiButton("등록 중…", secondary: false, disabled: true)
    ]
  );
}
