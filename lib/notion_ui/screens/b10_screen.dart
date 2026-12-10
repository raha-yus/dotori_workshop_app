import 'package:flutter/material.dart';
import '../widgets/ui_kit.dart';

/// B10 · 옵션 목록 펼침
/// 옵션 펼침 상태. 단일 선택 후 접힌 항목 오른쪽에 값 표시.
class B10Screen extends StatelessWidget {
  const B10Screen({super.key});
  @override
  Widget build(BuildContext context) => UiPage(
    id: "B10", title: "옵션 목록 펼침", mode: "sheet", action: "",
    children: <Widget>[
      const UiField("디자인","선택해주세요  ⌃"),
      UiCard("디자인 선택",<Widget>[
            const UiRow("결혼식 식권","○"),
            const UiRow("선생님 확인","○"),
            const UiRow("칭찬 1","○"),
            const UiRow("칭찬 2","○")
          ]),
      const UiField("잉크","구매 안 함  ⌄"),
      const UiNote("잉크는 구매 안 함 / 구매함(+2,000원).\nDIY는 도안 있음 / 추가 커스텀 필요.")
    ]
  );
}
