import 'package:flutter/material.dart';
import '../widgets/ui_kit.dart';

/// G03 · 조회 실패
/// 주문·파일함·소통방 조회 실패에 문구를 맞춰 재사용.
class G03Screen extends StatelessWidget {
  const G03Screen({super.key});
  @override
  Widget build(BuildContext context) => UiPage(
    id: "G03", title: "조회 실패", mode: "page", action: "다시 불러오기",
    children: <Widget>[
      UiCard("목록을 불러오지 못했어요",<Widget>[
            const UiText("잠시 후 다시 시도해주세요.",level: 0)
          ]),
      const UiNote("현재 화면의 입력 내용과 주문 상태는 유지돼요.")
    ]
  );
}
