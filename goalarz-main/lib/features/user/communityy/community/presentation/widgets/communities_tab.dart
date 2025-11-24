import 'package:flutter/material.dart';
import 'package:goalarz/features/user/communityy/community/data/models/community_model.dart';
import 'package:goalarz/features/user/communityy/community/presentation/views/new_community_screen.dart';
import 'package:goalarz/features/user/communityy/community/presentation/widgets/my_communities_section.dart';
import 'package:goalarz/features/user/communityy/community/presentation/widgets/search_box.dart';
import 'package:goalarz/features/user/communityy/community/presentation/widgets/suggested_section.dart';

class CommunitiesTab extends StatelessWidget {
  const CommunitiesTab({super.key});

  @override
  Widget build(BuildContext context) {
    final List<CommunityModel> myCommunities = [
      CommunityModel(name: "Mabne3raf4 Nel3ab", online: 55),
      CommunityModel(name: "Gamdeen El Kora", online: 14),
      CommunityModel(name: "El7arrefa", online: 32),
    ];

    final List<SuggestedCommunityModel> suggested = [
      SuggestedCommunityModel(
        title: "Kora",
        type: "Public",
        members: "164 members",
        buttonText: "Join",
        gradientColors: [0xFF03BC3E, 0xFF027A24],
      ),
      SuggestedCommunityModel(
        title: "El 7areefa",
        type: "Private",
        members: "16 players",
        buttonText: "Request to join",
        gradientColors: [0xFFFFC837, 0xFFFF8008],
      ),
    ];

    final TextEditingController searchController = TextEditingController();

    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SearchBox(controller: searchController),
          const SizedBox(height: 25),
          MyCommunitiesSection(
            myCommunities: myCommunities,
            onCreatePressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const NewCommunityScreen()),
              );
            },
          ),
          const SizedBox(height: 25),
          SuggestedSection(suggested: suggested),
        ],
      ),
    );
  }
}
