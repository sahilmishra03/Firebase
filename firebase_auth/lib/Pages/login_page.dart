import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_tutorial_1/pages/home_page.dart';
import 'package:firebase_tutorial_1/pages/reset_password.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

// 🔹 Email/Password login function
Future<bool> LoginIn(String email, String password) async {
  try {
    await FirebaseAuth.instance.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
    return true;
  } on FirebaseAuthException {
    return false;
  } catch (e) {
    return false;
  }
}

Future<void> AnonymousSignIn(BuildContext context) async {
  try {
    await FirebaseAuth.instance.signInAnonymously();

    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isLoggedIn', true);

    // Navigate to HomePage
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const HomePage()),
    );
  } on FirebaseAuthException catch (e) {
    debugPrint(e.toString());
  }
}

class LoginPage extends StatelessWidget {
  LoginPage({super.key});

  final TextEditingController _password = TextEditingController();
  final TextEditingController _email = TextEditingController();

  // 🔹 Handle email/password login
  void _login(BuildContext context) async {
    try {
      bool result = await LoginIn(_email.text, _password.text);
      if (result) {
        final prefs = await SharedPreferences.getInstance();
        await prefs.setBool('isLoggedIn', true);

        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const HomePage()),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Incorrect email or password')),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('An error occurred: $e')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Login')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Email Input
            TextFormField(
              controller: _email,
              decoration: const InputDecoration(
                labelText: 'Email',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),

            // Password Input
            TextFormField(
              controller: _password,
              obscureText: true,
              decoration: const InputDecoration(
                labelText: 'Password',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 24),

            // 🔹 Login Button
            ElevatedButton(
              onPressed: () => _login(context),
              child: const Text('Login'),
            ),
            const SizedBox(height: 24),

            // 🔹 Reset Password Button
            ElevatedButton(
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const SendResetLinkPage(),
                  ),
                );
              },
              child: const Text('Reset Password'),
            ),
            const SizedBox(height: 24),

            // 🔹 Anonymous Login Button
            ElevatedButton(
              onPressed: () {
                AnonymousSignIn(context);
              },
              child: const Text('Login Anonymously'),
            ),
            const SizedBox(height: 24),

            // 🔹 Sign Up Button (placeholder)
            TextButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Signup page not implemented")),
                );
              },
              child: const Text("Don't have an account? Sign Up"),
            ),
          ],
        ),
      ),
    );
  }
}
