import 'package:flutter/material.dart';
import 'package:goalarz/features/user/choose_friends/team_confirm_screen.dart';
import 'package:goalarz/features/user/choose_friends/view_all_friends.dart';

class AddFriendsScreen extends StatelessWidget {
  const AddFriendsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final double spacing = size.height * 0.025;

    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: size.width * 0.07,
            vertical: size.height * 0.03,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              /// 🏷️ العنوان الرئيسي
              Text(
                "Add friends to team",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: (size.width * 0.065).clamp(22, 28),
                  fontWeight: FontWeight.w700,
                  color: Colors.black,
                ),
              ),
              SizedBox(height: spacing * 0.5),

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
              SizedBox(height: spacing * 1.5),

              /// ⚽ عنوان الفريق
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
              SizedBox(height: spacing * 0.5),

              /// 🧑‍🤝‍🧑 حاوية الفريق (4 أماكن)
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(
                    color: const Color(0xFF025939),
                    width: 1,
                  ),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        _buildMemberAvatar("https://i.pravatar.cc/150?img=9"),
                        _buildAddCircle(),
                        _buildAddCircle(),
                        _buildAddCircle(),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        _buildAddCircle(),
                        const SizedBox(width: 16),
                        _buildAddCircle(),
                      ],
                    ),
                  ],
                ),
              ),

              SizedBox(height: spacing * 1.2),

              /// ➕ زر اختيار الأصدقاء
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

              /// ✅ الأزرار السفلية (Done / Skip)
              Column(
                children: [
                  SizedBox(
                    width: double.infinity,
                    height: 56,
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                             TeamConfirmScreen(selectedFriends: []),
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        side: const BorderSide(
                          color: Color(0xFFE0E0E0),
                          width: 1.2,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: const Text(
                        "Done",
                        style: TextStyle(
                          color: Color(0xFFBDBDBD),
                          fontWeight: FontWeight.w600,
                          fontSize: 16,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: spacing * 0.6),
                  SizedBox(
                    width: double.infinity,
                    height: 56,
                    child: OutlinedButton(
                      onPressed: () => Navigator.pop(context),
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: Color(0xFFE0E0E0)),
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

  /// 🧑‍💼 العضو الموجود
  Widget _buildMemberAvatar(String imageUrl) {
    return CircleAvatar(
      radius: 28,
      backgroundImage: NetworkImage(imageUrl),
    );
  }

  /// ➕ زر الإضافة الفارغ
  Widget _buildAddCircle() {
    return Container(
      width: 56,
      height: 56,
      decoration: BoxDecoration(
        border: Border.all(
          color: const Color(0xFF025939),
          width: 1.5,
        ),
        shape: BoxShape.circle,
      ),
      child: const Icon(Icons.add, color: Colors.black45),
    );
  }
}
