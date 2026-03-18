import 'package:flutter_test/flutter_test.dart';
import 'package:event_app/main.dart';

void main() {
  testWidgets('App loads discovery screen', (WidgetTester tester) async {
    await tester.pumpWidget(const EventApp());
    expect(find.text('Trending Now'), findsOneWidget);
  });
}
