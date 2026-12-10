import 'package:flutter/material.dart';
import '../widgets/ui_kit.dart';

/// G02 · 불러오는 중
/// 주문·자료 조회 로딩용 공통 컴포넌트.
class G02Screen extends StatelessWidget {
  const G02Screen({super.key});
  @override
  Widget build(BuildContext context) => UiPage(
    id: "G02", title: "불러오는 중", mode: "page", action: "",
    children: <Widget>[
      const UiSkeleton(),
      const UiSkeleton(),
      const UiLoader(),
      const UiText("주문을 불러오고 있어요.",level: 0)
    ]
  );
}
