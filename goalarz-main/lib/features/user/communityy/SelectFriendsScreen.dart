import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:goalarz/features/user/communityy/register_friends_screen.dart';
import 'all_friends_screen.dart';

class SelectFriendsScreen extends StatefulWidget {
  const SelectFriendsScreen({super.key});

  @override
  State<SelectFriendsScreen> createState() => _SelectFriendsScreenState();
}

class _SelectFriendsScreenState extends State<SelectFriendsScreen> {
  final List<Map<String, dynamic>> friends = [
    {
      "name": "Ahmed_Ziad",
      "image": "assets/images/Ellipse 51.png",
      "selected": false,
    },
    {
      "name": "Ahmed_Marawan",
      "image": "assets/images/Ellipse 51.png",
      "selected": false,
    },
    {
      "name": "Ahmed_ElSheikh",
      "image": "assets/images/Ellipse 51.png",
      "selected": true,
    },
    {
      "name": "Ahmed_Eid",
      "image": "assets/images/Ellipse 51.png",
      "selected": false,
    },
    {
      "name": "Ahmed_Mamdouh",
      "image": "assets/images/Ellipse 51.png",
      "selected": false,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "Select Friends:",
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    SystemSound.play(SystemSoundType.click);
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const AllFriendsScreen(),
                      ),
                    );
                  },
                  child: Row(
                    children: [
                      Text(
                        "View All",
                        style: TextStyle(
                          color: Colors.black87,
                          fontWeight: FontWeight.w500,
                          fontSize: 14,
                        ),
                      ),
                      SizedBox(width: 4),
                      Icon(
                        Icons.arrow_forward_ios,
                        size: 14,
                        color: Colors.black87,
                      ),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            Expanded(
              child: ListView.separated(
                itemCount: friends.length,
                separatorBuilder: (_, __) => const SizedBox(height: 12),
                itemBuilder: (context, index) {
                  final friend = friends[index];
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        friends[index]["selected"] =
                            !friends[index]["selected"];
                      });
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        border: Border.all(color: Colors.black12),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Row(
                        children: [
                          CircleAvatar(
                            radius: 25,
                            backgroundImage: AssetImage(friend["image"]),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              friend["name"],
                              style: const TextStyle(
                                color: Colors.black,
                                fontSize: 15,
                              ),
                            ),
                          ),
                          Checkbox(
                            activeColor: const Color(0xff03BC3E),
                            value: friend["selected"],
                            onChanged: (val) {
                              setState(() {
                                friends[index]["selected"] = val!;
                              });
                            },
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 25),

            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const RegisterFriendsScreen(),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xff03BC3E),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: const Text(
                  "Next",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 10),

            OutlinedButton(
              onPressed: () => Navigator.pop(context),
              style: OutlinedButton.styleFrom(
                side: const BorderSide(color: Colors.black12),
                minimumSize: const Size(double.infinity, 50),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: const Text(
                "Back",
                style: TextStyle(color: Colors.black, fontSize: 16),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
