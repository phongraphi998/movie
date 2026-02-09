import 'package:flutter_test/flutter_test.dart';
import 'package:movie/main.dart';

void main() {
  testWidgets('Movie app loads', (WidgetTester tester) async {
    await tester.pumpWidget(MyApp());

   
    expect(find.text('Movies'), findsOneWidget);
  });
}
