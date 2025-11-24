import 'package:flutter/material.dart';
import 'register_for_screen.dart';

class TeamBox extends StatelessWidget {
  const TeamBox({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xff03BC3E)),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Wrap(
        spacing: 16,
        runSpacing: 16,
        alignment: WrapAlignment.center,
        children: List.generate(5, (index) {
          if (index < 2) {
            return const CircleAvatar(
              radius: 28,
              backgroundImage: AssetImage("assets/images/Ellipse 51.png"),
            );
          } else {
            return GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const RegisterForScreen()),
                );
              },
              child: Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: const Color(0xff03BC3E),
                    width: 1.5,
                  ),
                ),
                child: const Center(
                  child: Icon(Icons.add, color: Color(0xff03BC3E), size: 28),
                ),
              ),
            );
          }
        }),
      ),
    );
  }
}
