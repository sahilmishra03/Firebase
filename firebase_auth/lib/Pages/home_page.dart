import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_tutorial_1/pages/login_page.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

// 🔹 Logout function
Future<void> loginOut(BuildContext context) async {
  try {
    await FirebaseAuth.instance.signOut();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isLoggedIn', false);

    // Navigate back to LoginPage
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => LoginPage()),
    );
  } on FirebaseAuthException catch (e) {
    debugPrint(e.toString());
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('HomePage')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('Welcome to Home Page 🎉'),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                loginOut(context);
              },
              child: const Text("Log Out"),
            ),
          ],
        ),
      ),
    );
  }
}
