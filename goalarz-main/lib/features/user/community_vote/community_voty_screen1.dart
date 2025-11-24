import 'package:flutter/material.dart';
import 'package:goalarz/features/user/community_vote/vote_details.dart';

import 'custom_vote_card.dart';
import 'more_vote_screen.dart';

class CommunityVoteScreen1 extends StatefulWidget {
  const CommunityVoteScreen1({super.key});

  @override
  State<CommunityVoteScreen1> createState() => _CommunityVoteScreen1State();
}

class _CommunityVoteScreen1State extends State<CommunityVoteScreen1> {
  int? selectedCard;

  final List<Map<String, dynamic>> cards = [
    {"title": "Kora", "type": "Public", "number": "123", "icon1": Icons.public, "icon2": Icons.person},
    {"title": "El 7areefa", "type": "Private", "number": "45", "icon1": Icons.public, "icon2": Icons.person},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xfffafafa),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            SizedBox(height: 30),
            Text(
              "Community Vote",
              style: TextStyle(
                fontSize: MediaQuery.of(context).size.width * 0.09,
                fontWeight: FontWeight.w700,
                color: Colors.black,
              ),
            ),
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text("View All", style: TextStyle(fontWeight: FontWeight.w500)),
                IconButton(onPressed: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => MoreVoteScreen(),));
                }, icon: Icon(Icons.arrow_forward)),
              ],
            ),
            SizedBox(height: 20),
            Expanded(
              child: ListView.builder(
                itemCount: cards.length,
                itemBuilder: (context, index) {
                  final card = cards[index];
                  return CustomVoteCard(
                    title: card["title"],
                    type: card["type"],
                    number: card["number"],
                    iconData1: card["icon1"],
                    iconData2: card["icon2"],
                    index: index,
                    selectedIndex: selectedCard,
                    onChanged: (i) {
                      setState(() {
                        selectedCard = i;
                      });
                    },
                  );
                },
              ),
            ),
            Text("Votes can be sent to ONLY 1 Community to avoid confusion sin enrolling in teams"),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  ElevatedButton(
                    onPressed: selectedCard != null
                        ? () {
                      final selected = cards[selectedCard!];
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => VoteDetails(
                            title: selected["title"],
                            color: selected["type"] == "Public"
                                ? const Color(0xff157b34)
                                : const Color(0xff98810b),
                          ),
                        ),
                      );
                    }
                        : null,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xff07F26D),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      minimumSize: const Size(double.infinity, 56),
                    ),
                    child: const Text(
                      "Next",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                  ),
                  SizedBox(height: 12),
                  OutlinedButton(
                    onPressed: () => Navigator.pop(context),
                    style: OutlinedButton.styleFrom(
                      side: BorderSide(color: Colors.grey[300]!),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      padding: EdgeInsets.symmetric(vertical: 18),
                      minimumSize: Size(double.infinity, 56),
                    ),
                    child: Text(
                      "Back",
                      style: TextStyle(fontSize: 18, color: Colors.grey[700]),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}