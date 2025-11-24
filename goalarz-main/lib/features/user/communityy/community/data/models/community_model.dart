class CommunityModel {
  final String name;
  final int online;

  CommunityModel({required this.name, required this.online});
}

class SuggestedCommunityModel {
  final String title;
  final String type;
  final String members;
  final String buttonText;
  final List<int> gradientColors;

  SuggestedCommunityModel({
    required this.title,
    required this.type,
    required this.members,
    required this.buttonText,
    required this.gradientColors,
  });
}
