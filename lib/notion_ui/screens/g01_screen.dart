import 'package:flutter/material.dart';
import '../widgets/ui_kit.dart';

/// G01 · 주문이 없어요
/// 구매자 빈 목록. 판매자는 “접수된 주문이 없어요” 변형.
class G01Screen extends StatelessWidget {
  const G01Screen({super.key});
  @override
  Widget build(BuildContext context) => UiPage(
    id: "G01", title: "주문이 없어요", mode: "page", action: "상품 둘러보기",
    children: <Widget>[
      UiCenter(<Widget>[
            const UiBrand(small: true),
            const UiText("아직 주문이 없어요",level: 2),
            const UiText("마음에 드는 도장을 찾아보세요.",level: 0)
          ])
    ]
  );
}
