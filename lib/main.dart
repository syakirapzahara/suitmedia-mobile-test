import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import 'core/theme/app_theme.dart';
import 'providers/user_list_provider.dart';
import 'providers/user_session_provider.dart';
import 'screens/first_screen.dart';
import 'services/user_api_service.dart';

void main() {
  runApp(const SuitmediaApp());
}

class SuitmediaApp extends StatelessWidget {
  const SuitmediaApp({
    super.key,
    this.userApiService,
  });

  final UserApiService? userApiService;

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => UserSessionProvider()),
        ChangeNotifierProvider(
          create: (_) => UserListProvider(apiService: userApiService),
        ),
      ],
      child: MaterialApp(
        title: 'Suitmedia Mobile Test',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        home: const FirstScreen(),
      ),
    );
  }
}
