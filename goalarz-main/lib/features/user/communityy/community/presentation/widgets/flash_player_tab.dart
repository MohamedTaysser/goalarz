import 'package:flutter/material.dart';
import 'package:goalarz/features/user/communityy/community/presentation/views/FlashPlayerDetailsScreen.dart';

class FlashPlayerTab extends StatelessWidget {
  const FlashPlayerTab({super.key});

  @override
  Widget build(BuildContext context) {
    final flashTeams = [
      {"title": "Kora", "needed": 7},
      {"title": "Kora", "needed": 7},
      {"title": "Kora", "needed": 7},
    ];

    return Container(
      color: const Color(0xffFAFAFA),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
      child: ListView.separated(
        itemCount: flashTeams.length,
        separatorBuilder: (_, __) => const SizedBox(height: 16),
        itemBuilder: (context, index) {
          final team = flashTeams[index];
          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const FlashPlayerDetailsScreen(),
                ),
              );
            },
            child: _FlashPlayerCard(
              title: team["title"].toString(),
              needed: team["needed"].toString(),
            ),
          );
        },
      ),
    );
  }
}

class _FlashPlayerCard extends StatelessWidget {
  final String title;
  final String needed;

  const _FlashPlayerCard({required this.title, required this.needed});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 140,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xff03BC3E), width: 1),
        gradient: const LinearGradient(
          colors: [Color(0xFF03BC3E), Color(0xFF025939)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        image: const DecorationImage(
          image: AssetImage("assets/images/cardimage.png"),
          fit: BoxFit.cover,
          opacity: 0.25,
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: Center(
              child: Text(
                title,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          Container(
            width: 100,
            height: double.infinity,
            decoration: BoxDecoration(
              color: const Color(0xFF07F26D),
              borderRadius: const BorderRadius.only(
                topRight: Radius.circular(16),
                bottomRight: Radius.circular(16),
              ),
              border: Border.all(color: const Color(0xff03BC3E), width: 1),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  needed,
                  style: const TextStyle(
                    color: Colors.black,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Text(
                  "Players\nNeeded",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Color(0xFF025939),
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
