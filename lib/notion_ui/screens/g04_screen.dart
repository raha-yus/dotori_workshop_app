import 'package:flutter/material.dart';
import '../widgets/ui_kit.dart';

/// G04 · 자료 등록 실패
/// 등록 실패·재시도. 기존 주문 단계 유지.
class G04Screen extends StatelessWidget {
  const G04Screen({super.key});
  @override
  Widget build(BuildContext context) => UiPage(
    id: "G04", title: "자료 등록 실패", mode: "page", action: "다시 올리기",
    children: <Widget>[
      const UiArt("선택한 샘플 유지",body: false),
      UiCard("자료를 등록하지 못했어요",<Widget>[
            const UiText("상대에게 전송되지 않았어요.\n선택한 자료와 설명은 그대로예요.",level: 0)
          ]),
      const UiField("설명","도토리 외곽선을 두껍게 해주세요.")
    ]
  );
}
