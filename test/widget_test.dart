import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:suitmedia_mobile_test/main.dart';
import 'package:suitmedia_mobile_test/models/user_model.dart';
import 'package:suitmedia_mobile_test/services/user_api_service.dart';

class _StubUserApiService extends UserApiService {
  _StubUserApiService(this._users);

  final List<UserModel> _users;

  @override
  Future<UserResponseModel> fetchUsers({
    required int page,
    int perPage = 10,
  }) async {
    return UserResponseModel(
      page: page,
      perPage: perPage,
      total: _users.length,
      totalPages: 1,
      users: _users,
    );
  }
}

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

  testWidgets(
    'Selecting a user on ThirdScreen updates SecondScreen without creating a new screen',
    (WidgetTester tester) async {
      final stubApi = _StubUserApiService(const [
        UserModel(
          id: 1,
          email: 'george.bluth@reqres.in',
          firstName: 'George',
          lastName: 'Bluth',
          avatar: '',
        ),
      ]);

      await tester.pumpWidget(SuitmediaApp(userApiService: stubApi));

      // Screen 1 -> Screen 2
      await tester.enterText(find.byType(TextField).at(0), 'John Doe');
      await tester.tap(find.text('NEXT'));
      await tester.pumpAndSettle();

      expect(find.text('Second Screen'), findsOneWidget);
      expect(find.text('Welcome'), findsOneWidget);
      expect(find.text('John Doe'), findsOneWidget);
      expect(find.text('Selected User Name'), findsOneWidget);

      // Screen 2 -> Screen 3
      await tester.tap(find.text('Choose a User'));
      await tester.pumpAndSettle();

      expect(find.text('Third Screen'), findsOneWidget);
      expect(find.text('George Bluth'), findsOneWidget);
      expect(find.text('GEORGE.BLUTH@REQRES.IN'), findsOneWidget);

      // Tap user -> returns to existing SecondScreen with updated name
      await tester.tap(find.text('George Bluth'));
      await tester.pumpAndSettle();

      expect(find.text('Second Screen'), findsOneWidget);
      expect(find.text('George Bluth'), findsOneWidget);
      expect(find.text('Selected User Name'), findsNothing);

      // Pressing back once from SecondScreen returns directly to FirstScreen
      await tester.tap(find.byTooltip('Back'));
      await tester.pumpAndSettle();
      expect(find.text('CHECK'), findsOneWidget);
    },
  );

  testWidgets('ThirdScreen displays empty state when API returns no users', (
    WidgetTester tester,
  ) async {
    final emptyApi = _StubUserApiService(const []);

    await tester.pumpWidget(SuitmediaApp(userApiService: emptyApi));

    await tester.enterText(find.byType(TextField).at(0), 'John Doe');
    await tester.tap(find.text('NEXT'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Choose a User'));
    await tester.pumpAndSettle();

    expect(find.text('No users found'), findsOneWidget);
  });
}
