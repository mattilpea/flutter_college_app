import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_college_app/main.dart';

void main() {
  testWidgets('shows the login screen', (WidgetTester tester) async {
    await tester.pumpWidget(const MyBristolCollegeApp());

    expect(find.text('My Bristol College App'), findsOneWidget);
    expect(find.text('Student prototype login'), findsOneWidget);
    expect(find.text('Login'), findsOneWidget);
  });
}
