import 'package:flutter_test/flutter_test.dart';
import 'package:counter_app/main.dart';

void main() {
  testWidgets('Counter increments and decrements', (tester) async {
    await tester.pumpWidget(const CounterApp());
    expect(find.text('50'), findsOneWidget);
    await tester.tap(find.byTooltip('Increment'));
    await tester.pump();
    expect(find.text('51'), findsOneWidget);
    await tester.tap(find.byTooltip('Decrement'));
    await tester.pump();
    expect(find.text('50'), findsOneWidget);
  });
}
