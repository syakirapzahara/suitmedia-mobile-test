import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:suitmedia_mobile_test/main.dart';

void main() {
  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  testWidgets('FirstScreen shows inputs, buttons, and palindrome dialog', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const SuitmediaApp());

    expect(find.byType(TextField), findsNWidgets(2));
    expect(find.text('CHECK'), findsOneWidget);
    expect(find.text('NEXT'), findsOneWidget);

    await tester.enterText(find.byType(TextField).at(1), 'kasur rusak');
    await tester.tap(find.text('CHECK'));
    await tester.pumpAndSettle();

    expect(find.text('isPalindrome'), findsOneWidget);

    await tester.tap(find.text('OK'));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField).at(1), 'suitmedia');
    await tester.tap(find.text('CHECK'));
    await tester.pumpAndSettle();

    expect(find.text('not palindrome'), findsOneWidget);
  });

  testWidgets('Next button navigates to SecondScreen with entered name', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const SuitmediaApp());

    await tester.enterText(find.byType(TextField).at(0), 'John Doe');
    await tester.tap(find.text('NEXT'));
    await tester.pumpAndSettle();

    expect(find.text('Second Screen'), findsOneWidget);
    expect(find.text('Welcome'), findsOneWidget);
    expect(find.text('John Doe'), findsOneWidget);
    expect(find.text('Selected User Name'), findsOneWidget);
    expect(find.text('Choose a User'), findsOneWidget);
  });
}
