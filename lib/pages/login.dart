import 'package:flutter/material.dart';
import 'package:study_buddy_finder/pages/register.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'dart:convert';
import 'package:crypto/crypto.dart';
import 'package:study_buddy_finder/pages/study_buddy_board.dart';
import 'package:study_buddy_finder/validation/profile_validation.dart';
import 'package:study_buddy_finder/widgets/forgot_password_link.dart';

int failedLogins = 0;

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}
class _HomePageState extends State<HomePage> {
    final usernameController = TextEditingController();
  final passwordController = TextEditingController();
  String? loginError;

  Future<void> _logIn() async {
    final message = validateLogin(usernameController.text, passwordController.text);
    if (message != null) {
      setState(() {
        loginError = message;
      });
      return;
    }

    final hashed = md5.convert(utf8.encode(passwordController.text)).toString();

       try {
      final ok = await Supabase.instance.client.rpc(
        'check_login',
        params: {
          'p_username': usernameController.text,
          'p_password': hashed,
        },
      );

      if (!mounted) return;

      if (ok != true) {
        setState(() {
          loginError = 'Invalid username or password';
          failedLogins++;
          if (failedLogins >= 4){
            onPressed: null;
            loginError = 'Too many failed attempts! Please try again later';
          };
        });
        return;
      }
    } catch (error) {
      if (!mounted) return;
      setState(() {
        loginError = 'Could not log in. Please try again.';
      });
      return;
    }

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const StudyBuddyBoardPage()),
    );
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Log In')),
      body: Center(
        child:ConstrainedBox(
          constraints: const BoxConstraints(
            maxWidth: 200.0,
          ),
          child:Column(
            mainAxisAlignment: MainAxisAlignment.center, // Centers vertically
            crossAxisAlignment: CrossAxisAlignment.center,
            spacing: 10,
            children: [
              TextField(
               controller: usernameController,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: 'Username',
                ),
              ),
              TextField(
                controller: passwordController,
                  obscureText: true,
                  decoration: InputDecoration(
                    errorText: loginError,
                    border: OutlineInputBorder(),
                    labelText: 'Password',
                ),
              ),
            
              ElevatedButton(
                child: const Text('Log in'),
                onPressed: _logIn, 
              ),

              const ForgotPasswordLink(),

              InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const SignUpPage()),
                  );
                },
                child: const Text(
                  'Register',
                  style: TextStyle(
                    color: Colors.blue,
                    decoration: TextDecoration.underline, // Adds the underline look
                    fontSize: 16,
                  ),
                ),
              ),
            ],
        )
        ),
        
      ),
    //Contact Support
    bottomNavigationBar: BottomAppBar(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Text(
              'Contact Support: ',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
              ),
            ),
            SelectableText(
              'StudyBuddySupport@gmail.com',
              style: TextStyle(
                fontSize: 14,
                color: Colors.blue,
              ),
            ),
          ],
        ),
      ),
    ),
    ); 
  }
}
