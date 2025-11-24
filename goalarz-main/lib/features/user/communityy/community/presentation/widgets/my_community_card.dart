import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:goalarz/features/user/communityy/ChatScreen.dart';
import 'package:goalarz/features/user/communityy/community/data/models/community_model.dart';

class MyCommunityCard extends StatelessWidget {
  final CommunityModel community;
  const MyCommunityCard({super.key, required this.community});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        SystemSound.play(SystemSoundType.click);
        Navigator.of(
          context,
          rootNavigator: true,
        ).push(MaterialPageRoute(builder: (context) => ChatScreen()));
      },
      child: Container(
        width: 300,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: const Color(0xff03BC3E),
          image: const DecorationImage(
            image: AssetImage("assets/images/cardimage.png"),
            fit: BoxFit.cover,
            opacity: 0.25,
          ),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              community.name,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
            const Spacer(),
            Center(
              child: Container(
                height: 30,
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.circle, color: Color(0XFF025939), size: 8),
                    const SizedBox(width: 4),
                    RichText(
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text: "${community.online}",
                            style: const TextStyle(
                              color: Color(0XFF025939),
                              fontWeight: FontWeight.bold,
                              fontSize: 13,
                            ),
                          ),
                          const TextSpan(
                            text: " Online",
                            style: TextStyle(
                              color: Colors.green,
                              fontWeight: FontWeight.w400,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
