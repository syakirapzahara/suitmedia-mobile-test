import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../core/utils/palindrome_checker.dart';
import '../providers/user_session_provider.dart';
import '../widgets/custom_text_field.dart';
import 'second_screen.dart';

class FirstScreen extends StatefulWidget {
  const FirstScreen({super.key});

  @override
  State<FirstScreen> createState() => _FirstScreenState();
}

class _FirstScreenState extends State<FirstScreen> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _palindromeController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _palindromeController.dispose();
    super.dispose();
  }

  void _handleCheckPalindrome() {
    final sentence = _palindromeController.text.trim();

    if (sentence.isEmpty) {
      _showResultDialog('Please enter a sentence first');
      return;
    }

    final result = PalindromeChecker.isPalindrome(sentence);
    final message = result ? 'isPalindrome' : 'not palindrome';
    _showResultDialog(message);
  }

  void _showResultDialog(String message) {
    showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: const Text('Palindrome Check'),
          content: Text(message),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: const Text('OK'),
            ),
          ],
        );
      },
    );
  }

  void _handleNext() {
    final name = _nameController.text.trim();

    if (name.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter your name first'),
        ),
      );
      return;
    }

    context.read<UserSessionProvider>().setName(name);

    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => const SecondScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(
            'assets/images/background.png',
            fit: BoxFit.cover,
          ),
          SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 32),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Image.asset(
                      'assets/images/btn_add_photo.png',
                      width: 116,
                      height: 116,
                    ),
                    const SizedBox(height: 51),
                    CustomTextField(
                      controller: _nameController,
                      hintText: 'Name',
                      textInputAction: TextInputAction.next,
                    ),
                    const SizedBox(height: 16),
                    CustomTextField(
                      controller: _palindromeController,
                      hintText: 'Palindrome',
                      textInputAction: TextInputAction.done,
                      onSubmitted: (_) => _handleCheckPalindrome(),
                    ),
                    const SizedBox(height: 45),
                    ElevatedButton(
                      onPressed: _handleCheckPalindrome,
                      child: const Text('CHECK'),
                    ),
                    const SizedBox(height: 15),
                    ElevatedButton(
                      onPressed: _handleNext,
                      child: const Text('NEXT'),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
