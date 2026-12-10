import 'package:flutter/material.dart';
import '../widgets/ui_kit.dart';

/// B06 · DIY 제작 기준
/// 추가 안내 화면. 미확정 소재·색상·기간은 약속하지 않는다.
class B06Screen extends StatelessWidget {
  const B06Screen({super.key});
  @override
  Widget build(BuildContext context) => UiPage(
    id: "B06", title: "DIY 제작 기준", mode: "page", action: "",
    children: <Widget>[
      UiCard("두껍고 단순한 형태",<Widget>[
            const UiText("원통 · 둥근 사각 · 도토리 등",level: 0)
          ]),
      UiCard("초기 권장 크기",<Widget>[
            const UiRow("몸체 폭·깊이","각 60mm 이내"),
            const UiRow("몸체 높이","80mm 이내"),
            const UiRow("도장면 지름","45mm 고정")
          ]),
      UiCard("별도 검토해요",<Widget>[
            const UiText("얇고 긴 장식·정밀 피규어·관절·기어는 접수가 어려워요.",level: 0)
          ]),
      const UiNote("권장 기준이며 제작 가능 보장이 아니에요. 자료 확인 후 단순화 대안을 안내할 수 있어요.")
    ]
  );
}
