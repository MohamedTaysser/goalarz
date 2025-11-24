import 'package:flutter/material.dart';
import 'register_myself_screen.dart';
import 'register_option.dart';
import 'package:goalarz/features/user/communityy/SelectFriendsScreen.dart';

class RegisterForScreen extends StatelessWidget {
  const RegisterForScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 60),
        child: Column(
          children: [
            const Text(
              "Register for:",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 50),
            RegisterOptionTile(
              text: "Myself",
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const RegisterMyselfScreen()),
              ),
            ),
            const SizedBox(height: 20),
            RegisterOptionTile(
              text: "Friends",
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const SelectFriendsScreen()),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
