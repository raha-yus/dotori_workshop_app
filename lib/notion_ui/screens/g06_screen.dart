import 'package:flutter/material.dart';
import '../widgets/ui_kit.dart';

/// G06 · 접근할 수 없어요
/// 주문 ID·역할 검사 실패 시 자료 노출하지 않음.
class G06Screen extends StatelessWidget {
  const G06Screen({super.key});
  @override
  Widget build(BuildContext context) => UiPage(
    id: "G06", title: "접근할 수 없어요", mode: "page", action: "내 주문으로",
    children: <Widget>[
      UiCard("현재 역할로 볼 수 없는 주문이에요",<Widget>[
            const UiText("내 주문으로 돌아가 다시 선택해주세요.",level: 0)
          ])
    ]
  );
}
