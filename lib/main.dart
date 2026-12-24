import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import 'core/theme/app_theme.dart';
import 'providers/user_session_provider.dart';
import 'screens/first_screen.dart';

void main() {
  runApp(const SuitmediaApp());
}

class SuitmediaApp extends StatelessWidget {
  const SuitmediaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => UserSessionProvider()),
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
