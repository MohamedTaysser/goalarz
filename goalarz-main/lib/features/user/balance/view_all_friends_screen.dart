import 'package:flutter/material.dart';
import 'package:goalarz/features/user/balance/send_balance.dart';

class ViewAllFriendsScreen extends StatefulWidget {
  const ViewAllFriendsScreen({super.key});

  @override
  State<ViewAllFriendsScreen> createState() => _ViewAllFriendsScreenState();
}

class _ViewAllFriendsScreenState extends State<ViewAllFriendsScreen> {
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

      // ✅ زر ثابت أسفل الشاشة
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
        child: SizedBox(
          height: 56,
          width: double.infinity,
          child: ElevatedButton(
            onPressed: () {
              if (selectedFriend != null) {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        SendBalance(name: selectedFriend),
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
      ),

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: ListView.builder(
            itemCount: friends.length,
            itemBuilder: (context, index) {
              final friend = friends[index];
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
            },
          ),
        ),
      ),
    );
  }
}
