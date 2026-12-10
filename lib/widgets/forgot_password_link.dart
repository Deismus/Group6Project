import 'package:flutter/material.dart';

const String supportEmail = 'StudyBuddySupport@gmail.com';

class ForgotPasswordLink extends StatelessWidget {
  const ForgotPasswordLink({super.key});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => showForgotPasswordDialog(context),
      child: const Text(
        'Forgot password?',
        style: TextStyle(
          color: Colors.blue,
          decoration: TextDecoration.underline,
          fontSize: 16,
        ),
      ),
    );
  }
}

Future<void> showForgotPasswordDialog(BuildContext context) {
  return showDialog<void>(
    context: context,
    builder: (dialogContext) => AlertDialog(
      title: const Text('Reset your password'),
      content: const Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Email us and include your username. A team member will '
            'verify your identity and send you a password reset.',
          ),
          SizedBox(height: 12),
          SelectableText(
            supportEmail,
            style: TextStyle(color: Colors.blue),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(dialogContext).pop(),
          child: const Text('Close'),
        ),
      ],
    ),
  );
}
