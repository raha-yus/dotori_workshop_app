import 'package:flutter/material.dart';
import '../widgets/ui_kit.dart';

/// G10 · 파일함이 비었어요
/// 자료 유형별 빈 상태. 조회 실패와 구분.
class G10Screen extends StatelessWidget {
  const G10Screen({super.key});
  @override
  Widget build(BuildContext context) => UiPage(
    id: "G10", title: "파일함이 비었어요", mode: "page", action: "소통방으로 돌아가기",
    children: <Widget>[
      const UiTabs(<String>["구매자 자료","시안","확정본","완성품"]),
      UiCenter(<Widget>[
            const UiText("아직 등록된 자료가 없어요",level: 2),
            const UiText("등록한 자료는 이곳에 모아둘게요.",level: 0)
          ])
    ]
  );
}
