import 'package:flutter/material.dart';
import '../widgets/ui_kit.dart';

/// A03 · 가입 폼 체험
/// 기획서 11절의 가입 폼 검증용 화면. 계정 생성 없음.
class A03Screen extends StatelessWidget {
  const A03Screen({super.key});
  @override
  Widget build(BuildContext context) => UiPage(
    id: "A03", title: "가입 폼 체험", mode: "page", action: "입력 확인",
    children: <Widget>[
      const UiField("이름","테스트 구매자"),
      const UiField("이메일","sample@example.com"),
      const UiField("비밀번호","••••••••"),
      const UiNote("입력 검증만 체험해요.\n실제 계정과 비밀번호는 저장하지 않아요.")
    ]
  );
}
