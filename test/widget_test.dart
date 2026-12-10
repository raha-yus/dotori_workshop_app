import 'package:flutter_test/flutter_test.dart';
import 'package:dotori_workshop_app/main.dart';

void main() {
  testWidgets('Original UI opens start screen and role selection', (tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();
    expect(find.text('체험 시작'), findsOneWidget);
    expect(tester.takeException(), isNull);
    await tester.tap(find.text('체험 시작'));
    await tester.pumpAndSettle();
    expect(find.text('어떤 역할로 시작할까요?'), findsOneWidget);
    expect(find.text('구매자로 시작'), findsOneWidget);
    expect(find.text('판매자로 시작'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
