import 'package:flutter/material.dart';
import '../widgets/ui_kit.dart';

/// C04 · 결제 처리 중
/// 처리 중 버튼 비활성화·중복 주문 방지 상태.
class C04Screen extends StatelessWidget {
  const C04Screen({super.key});
  @override
  Widget build(BuildContext context) => UiPage(
    id: "C04", title: "결제 처리 중", mode: "page", action: "",
    children: <Widget>[
      UiCenter(<Widget>[
            const UiLoader(),
            const UiText("주문을 확인하고 있어요",level: 2),
            const UiText("잠시만 기다려주세요.",level: 0)
          ]),
      const UiNote("처리 중에는 버튼을 다시 누를 수 없어요.")
    ]
  );
}
