import 'package:flutter/material.dart';
import '../widgets/ui_kit.dart';

/// F07 · 완성품 등록
/// 사진/샘플·설명 게시. 수정본은 새 버전으로 저장.
class F07Screen extends StatelessWidget {
  const F07Screen({super.key});
  @override
  Widget build(BuildContext context) => UiPage(
    id: "F07", title: "완성품 등록", mode: "page", action: "완성품 올리기",
    children: <Widget>[
      UiCard("완성품 자료",<Widget>[
            const UiButton("완성품 샘플 선택", secondary: true, disabled: false),
            const UiArt("완성품 샘플",body: true)
          ]),
      const UiField("제작 결과 설명","날인·조립·뚜껑 상태를 확인했어요."),
      const UiNote("등록 후 구매자의 완성품 승인을 기다려요.")
    ]
  );
}
