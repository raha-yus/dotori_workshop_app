import 'package:flutter/material.dart';
import '../widgets/ui_kit.dart';

/// C01 · 주문 정보
/// 단일 상품·수량 1·단일 배송지. 주소검색 API 없음.
class C01Screen extends StatelessWidget {
  const C01Screen({super.key});
  @override
  Widget build(BuildContext context) => UiPage(
    id: "C01", title: "주문 정보", mode: "page", action: "모의 결제 확인",
    children: <Widget>[
      const UiNote("실제 개인정보 대신 테스트 값을 입력해주세요."),
      const UiField("받는 사람","테스트 구매자"),
      const UiField("연락처","010-0000-0000"),
      const UiField("주소","테스트시 공방로 1"),
      const UiField("상세 주소","101호"),
      const UiField("배송 요청사항","문 앞에 놓아주세요."),
      UiCard("주문 상품",<Widget>[
            const UiRow("그림 맞춤 도장","20,000원"),
            const UiRow("잉크","구매 안 함"),
            const UiRow("배송비","2,000원"),
            const UiRow("총액","22,000원")
          ])
    ]
  );
}
