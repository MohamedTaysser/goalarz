import 'package:flutter/material.dart';
import 'package:goalarz/features/user/communityy/community/data/models/community_model.dart';
import 'package:goalarz/features/user/communityy/community/presentation/widgets/suggested_community_card.dart';

class SuggestedSection extends StatelessWidget {
  final List<SuggestedCommunityModel> suggested;

  const SuggestedSection({super.key, required this.suggested});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Suggested",
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        ...suggested.map(
          (s) => Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: SuggestedCommunityCard(community: s),
          ),
        ),
      ],
    );
  }
}
