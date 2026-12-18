import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:user_feedback/ui/user_detail.dart';

void main() {
  testWidgets('UserDetail screen renders form fields and Continue button', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: UserDetail()));

    expect(find.text('User Details'), findsOneWidget);
    expect(find.text('First Name'), findsOneWidget);
    expect(find.text('Last Name'), findsOneWidget);
    expect(find.text('Phone Number'), findsOneWidget);
    expect(find.text('Email'), findsOneWidget);
    expect(find.text('Continue'), findsOneWidget);
  });
}
