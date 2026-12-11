import 'package:flutter_test/flutter_test.dart';
import 'package:dotori_workshop_app/main.dart';

void main() {
  testWidgets('구매자 역할을 선택하면 구매자 홈으로 이동한다', (tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    expect(find.text('어떤 역할로 시작할까요?'), findsOneWidget);
    expect(find.text('구매자로 시작'), findsOneWidget);
    expect(find.text('판매자로 시작'), findsOneWidget);

    await tester.tap(find.text('구매자로 시작'));
    await tester.pumpAndSettle();

    expect(find.text('작은 도장, 나만의 이야기'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('판매자 역할을 선택하면 판매자 주문 관리로 이동한다', (tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    expect(find.text('어떤 역할로 시작할까요?'), findsOneWidget);
    expect(find.text('구매자로 시작'), findsOneWidget);
    expect(find.text('판매자로 시작'), findsOneWidget);

    await tester.tap(find.text('판매자로 시작'));
    await tester.pumpAndSettle();

    expect(find.text('판매자 주문 관리'), findsOneWidget);
    expect(find.text('판매자 체험 중 · 역할 전환은 마이에서 할 수 있어요.'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
