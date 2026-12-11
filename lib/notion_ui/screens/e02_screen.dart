import 'package:flutter/material.dart';
import '../widgets/ui_kit.dart';

/// E02 · 샘플 선택
/// assets 내장 자료 선택창. 선택 후 접수 화면으로 돌아간다.
class E02Screen extends StatelessWidget {
  const E02Screen({super.key});
  @override
  Widget build(BuildContext context) => UiPage(
    id: "E02", title: "샘플 선택", mode: "sheet", action: "이 샘플 선택",
    children: <Widget>[
      const UiNote("앱에 포함된 시연용 자료예요."),
      UiGrid(<Widget>[
            const UiArt("그림 샘플 01",body: false),
            const UiArt("글씨 샘플 02",body: false),
            const UiArt("몸체 샘플 03",body: true),
            const UiArt("도장면 샘플 04",body: false)
          ]),
      /*UiCard("선택한 자료",<Widget>[
            const UiRow("그림 샘플 01","✓")
          ])*/
    ]
  );
}
