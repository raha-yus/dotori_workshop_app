import 'package:flutter/material.dart';
import '../widgets/ui_kit.dart';

/// C02 · 입력값 확인
/// 필수값 오류와 보존되는 입력값을 함께 표시.
class C02Screen extends StatelessWidget {
  const C02Screen({super.key});
  @override
  Widget build(BuildContext context) => UiPage(
    id: "C02", title: "입력값 확인", mode: "page", action: "다시 확인하기",
    children: <Widget>[
      const UiField("받는 사람","입력해주세요"),
      const UiText("받는 사람을 입력해주세요.", level: -1),
      const UiField("연락처","010"),
      const UiText("연락처 형식을 확인해주세요.", level: -1),
      const UiField("주소","입력해주세요"),
      const UiText("주소를 입력해주세요.", level: -1),
      const UiField("배송 요청사항","문 앞에 놓아주세요."),
      const UiNote("입력한 내용은 유지돼요. 표시된 항목을 확인해주세요.")
    ]
  );
}
