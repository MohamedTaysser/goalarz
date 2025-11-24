import 'package:flutter/material.dart';
import 'package:goalarz/features/user/choose_friends/view_all_friends.dart';
import 'package:goalarz/features/user/communityy/ChatScreen.dart';

class TeamConfirmScreen extends StatelessWidget {
  final List<String> selectedFriends;

  const TeamConfirmScreen({super.key, required this.selectedFriends});

  final List<Map<String, dynamic>> allFriends = const [
    {'name': 'Ahmed_Zed', 'image': 'https://i.pravatar.cc/150?img=1'},
    {'name': 'Ahmed_Marawan', 'image': 'https://i.pravatar.cc/150?img=2'},
    {'name': 'Ahmed_ElSheikh', 'image': 'https://i.pravatar.cc/150?img=3'},
    {'name': 'Ahmed_Eid', 'image': 'https://i.pravatar.cc/150?img=4'},
    {'name': 'Ahmed_Mamdouh', 'image': 'https://i.pravatar.cc/150?img=5'},
  ];

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final selectedImages = allFriends
        .where((f) => selectedFriends.contains(f['name']))
        .map((f) => f['image'] as String)
        .toList();

    return Scaffold(
      backgroundColor: const Color(0xffFAFAFA),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: size.width * 0.07,
            vertical: size.height * 0.03,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              /// 🏷️ العنوان
              Text(
                "Add friends to team",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: (size.width * 0.065).clamp(22, 28),
                  fontWeight: FontWeight.w700,
                  color: Colors.black,
                ),
              ),
              SizedBox(height: size.height * 0.015),

              /// 📝 الوصف
              Text(
                "In order to reduce confusion while reserving places for your desired teammates during votes, you can reserve places in your team while finishing up submitting the poll on the community you selected.",
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.grey[700],
                  fontSize: (size.width * 0.035).clamp(13, 15),
                  height: 1.4,
                ),
              ),
              SizedBox(height: size.height * 0.04),

              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Your team:",
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: (size.width * 0.05).clamp(18, 22),
                    color: Colors.black,
                  ),
                ),
              ),
              SizedBox(height: size.height * 0.015),

              /// 👥 قائمة الفريق
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(color: const Color(0xFF025939)),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Wrap(
                  alignment: WrapAlignment.center,
                  spacing: 16,
                  runSpacing: 12,
                  children: [
                    ...selectedImages.map(_buildTeamMember).toList(),
                    for (int i = selectedImages.length; i < 5; i++)
                      _buildAddButton(),
                  ],
                ),
              ),

              SizedBox(height: size.height * 0.03),

              InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) =>  FriendsListScreen()),
                  );
                },
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: const [
                    Text(
                      "Select Friends",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.black,
                      ),
                    ),
                    SizedBox(width: 6),
                    Icon(Icons.arrow_forward, color: Colors.black, size: 20),
                  ],
                ),
              ),

              const Spacer(),
              Column(
                children: [
                  SizedBox(
                    width: double.infinity,
                    height: 56,
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                              builder: (context) => const ChatScreen()),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color(0xFF07F26D),
                        side: const BorderSide(color: Color(0xFF07F26D)),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: const Text(
                        "Done",
                        style: TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.w600,
                          fontSize: 16,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: size.height * 0.02),
                  SizedBox(
                    width: double.infinity,
                    height: 56,
                    child: OutlinedButton(
                      onPressed: () => Navigator.pop(context),
                      style: OutlinedButton.styleFrom(
                        side:  BorderSide(color: Colors.grey[300]!),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: const Text(
                        "Skip",
                        style: TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.w600,
                          fontSize: 16,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTeamMember(String imageUrl) {
    return CircleAvatar(
      radius: 28,
      backgroundImage: NetworkImage(imageUrl),
    );
  }

  Widget _buildAddButton() {
    return Container(
      width: 56,
      height: 56,
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xFF025939)),
        shape: BoxShape.circle,
      ),
      child: const Icon(Icons.add, color: Colors.black45),
    );
  }
}
