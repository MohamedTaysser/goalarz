import 'package:flutter/material.dart';
import 'package:goalarz/features/user/balance/send_balance.dart';
import 'package:goalarz/features/user/balance/view_all_friends_screen.dart';

class SendBalanceFriendScreen extends StatefulWidget {
  const SendBalanceFriendScreen({super.key});

  @override
  State<SendBalanceFriendScreen> createState() => _SendBalanceFriendScreenState();
}

class _SendBalanceFriendScreenState extends State<SendBalanceFriendScreen> {
  String? selectedFriend;

  final List<Map<String, String>> friends = [
    {"name": "Ahmed_Ziad", "image": "assets/images/player.jpg"},
    {"name": "Ahmed_Marawan", "image": "assets/images/player.jpg"},
    {"name": "Ahmed_ElSheikh", "image": "assets/images/player.jpg"},
    {"name": "Ahmed_Eid", "image": "assets/images/player.jpg"},
    {"name": "Ahmed_Mamdouh", "image": "assets/images/player.jpg"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
      appBar: AppBar(
        backgroundColor: const Color(0xFFFAFAFA),
        elevation: 0,
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.black),
        ),
      ),

      // ✅ الزرار ثابت تحت
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              height: 56,
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  if (selectedFriend != null) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => SendBalance(name: selectedFriend),
                      ),
                    );
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("Please select a friend first."),
                        backgroundColor: Colors.redAccent,
                      ),
                    );
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF07F26D),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: const Text(
                  "Submit",
                  style: TextStyle(
                    fontFamily: 'Delight',
                    fontWeight: FontWeight.w600,
                    fontSize: 16,
                    color: Color(0xFF121212),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 56,
              width: double.infinity,
              child: OutlinedButton(
                onPressed: () => Navigator.pop(context),
                style: OutlinedButton.styleFrom(
                  side: BorderSide(
                    color: Colors.black.withOpacity(0.25),
                    width: 0.5,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: const Text(
                  "Back",
                  style: TextStyle(
                    fontFamily: 'Delight',
                    fontSize: 16,
                    color: Color(0xFF121212),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),

      // ✅ جسم الصفحة كـ ListView
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          child: ListView(
            children: [
              const Text(
                "Select Friend:",
                style: TextStyle(
                  fontFamily: 'Delight',
                  fontWeight: FontWeight.w600,
                  fontSize: 24,
                  color: Color(0xFF121212),
                ),
              ),
              const SizedBox(height: 12),

              // 🔹 View All link
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const ViewAllFriendsScreen(),
                    ),
                  );
                },
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: const [
                    Text(
                      "View All",
                      style: TextStyle(
                        fontFamily: 'Delight',
                        fontSize: 16,
                        color: Color(0xFF121212),
                      ),
                    ),
                    SizedBox(width: 8),
                    Icon(Icons.arrow_forward, size: 14, color: Colors.black),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // 🔹 Friends list
              ...friends.map((friend) {
                final name = friend["name"]!;
                final image = friend["image"]!;
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8.0),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(8),
                    onTap: () => setState(() => selectedFriend = name),
                    child: Row(
                      children: [
                        CircleAvatar(
                          radius: 24,
                          backgroundImage: AssetImage(image),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Text(
                            name,
                            style: const TextStyle(
                              fontFamily: 'Delight',
                              fontSize: 16,
                              color: Color(0xFF121212),
                            ),
                          ),
                        ),
                        Container(
                          width: 22,
                          height: 22,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: const Color(0xFF025939),
                              width: 2,
                            ),
                          ),
                          child: selectedFriend == name
                              ? Container(
                            margin: const EdgeInsets.all(4),
                            decoration: const BoxDecoration(
                              color: Color(0xFF025939),
                              shape: BoxShape.circle,
                            ),
                          )
                              : null,
                        ),
                      ],
                    ),
                  ),
                );
              }).toList(),
            ],
          ),
        ),
      ),
    );
  }
}
