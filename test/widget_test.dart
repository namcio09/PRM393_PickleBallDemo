import 'package:assignment_group5/main.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('app shows title', (tester) async {
    await tester.pumpWidget(const PickleZoneApp());
    expect(find.text('PickleZone'), findsOneWidget);
  });
}
