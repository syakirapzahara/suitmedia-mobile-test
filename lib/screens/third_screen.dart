import 'package:material_ui/material_ui.dart';

import '../widgets/custom_app_bar.dart';

class ThirdScreen extends StatelessWidget {
  const ThirdScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      appBar: CustomAppBar(title: 'Third Screen'),
      body: Center(
        child: Text('Third Screen (Users list coming in Stage 5)'),
      ),
    );
  }
}
