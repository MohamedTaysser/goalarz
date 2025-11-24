import 'package:flutter/material.dart';
import 'package:goalarz/features/user/communityy/ChatScreen.dart';
import 'package:goalarz/features/user/communityy/community/data/models/community_model.dart';
import 'package:goalarz/features/user/communityy/community/presentation/views/community_details_screen.dart';

class SuggestedCommunityCard extends StatefulWidget {
  final SuggestedCommunityModel community;

  const SuggestedCommunityCard({super.key, required this.community});

  @override
  State<SuggestedCommunityCard> createState() => _SuggestedCommunityCardState();
}

class _SuggestedCommunityCardState extends State<SuggestedCommunityCard> {
  String? buttonText;

  @override
  void initState() {
    super.initState();
    buttonText = widget.community.buttonText;
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => CommunityDetailsScreen(community: widget.community),
          ),
        );
      },
      child: Container(
        width: double.infinity,
        height: 120,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: widget.community.gradientColors.map((e) => Color(e)).toList(),
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(16),
          image: const DecorationImage(
            image: AssetImage("assets/images/cardimage.png"),
            fit: BoxFit.cover,
            opacity: 0.15,
          ),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // النصوص كما هي
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  widget.community.title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                  ),
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    Icon(
                      widget.community.type.toLowerCase() == "public"
                          ? Icons.lock_open
                          : Icons.lock,
                      color: Colors.white,
                      size: 16,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      widget.community.type,
                      style: const TextStyle(color: Colors.white, fontSize: 13),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    const Icon(Icons.person, color: Colors.white, size: 16),
                    const SizedBox(width: 6),
                    Text(
                      widget.community.members,
                      style: const TextStyle(color: Colors.white, fontSize: 13),
                    ),
                  ],
                ),
              ],
            ),

            // 👇 الزر المعدّل فقط
            InkWell(
              onTap: () {
                if (buttonText!.toLowerCase().contains("join") &&
                    widget.community.type.toLowerCase() == "public") {
                  // افتح الشات بدل join
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const ChatScreen()),
                  );
                } else if (buttonText!.toLowerCase().contains("request") &&
                    widget.community.type.toLowerCase() == "private") {
                  // غير النص إلى Request sent
                  setState(() {
                    buttonText = "Request sent";
                  });
                }
              },
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(30),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                child: Text(
                  buttonText!,
                  style: const TextStyle(
                    color: Color(0xff026723),
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}