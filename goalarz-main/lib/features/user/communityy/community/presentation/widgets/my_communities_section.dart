import 'package:flutter/material.dart';
import 'package:goalarz/features/user/communityy/community/data/models/community_model.dart';
import 'package:goalarz/features/user/communityy/community/presentation/widgets/my_community_card.dart';

class MyCommunitiesSection extends StatelessWidget {
  final List<CommunityModel> myCommunities;
  final VoidCallback onCreatePressed;

  const MyCommunitiesSection({
    super.key,
    required this.myCommunities,
    required this.onCreatePressed,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              "My Communities",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(30),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: TextButton.icon(
                onPressed: onCreatePressed,
                icon: const Icon(Icons.add, color: Color(0xff03BC3E), size: 20),
                label: const Text(
                  "Create",
                  style: TextStyle(
                    color: Color(0xff03BC3E),
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        SizedBox(
          height: 130,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: myCommunities.length,
            separatorBuilder: (_, __) => const SizedBox(width: 12),
            itemBuilder: (context, index) =>
                MyCommunityCard(community: myCommunities[index]),
          ),
        ),
      ],
    );
  }
}
