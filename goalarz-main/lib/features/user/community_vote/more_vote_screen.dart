import 'package:flutter/material.dart';
import 'package:goalarz/features/user/community_vote/vote_details.dart';
import 'custom_vote_card.dart';

class MoreVoteScreen extends StatefulWidget {
  const MoreVoteScreen({super.key});

  @override
  State<MoreVoteScreen> createState() => _MoreVoteScreenState();
}

class _MoreVoteScreenState extends State<MoreVoteScreen> {
  int? selectedCard;

  final List<Map<String, dynamic>> cards = [
    {"title": "Kora", "type": "Public", "number": "123", "icon1": Icons.public, "icon2": Icons.person},
    {"title": "El 7areefa", "type": "Private", "number": "45", "icon1": Icons.lock, "icon2": Icons.person},
    {"title": "Kora", "type": "Public", "number": "123", "icon1": Icons.public, "icon2": Icons.person},
    {"title": "El 7areefa", "type": "Private", "number": "45", "icon1": Icons.lock, "icon2": Icons.person},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfffafafa),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Text(
                "Community Vote",
                style: TextStyle(
                  fontSize: MediaQuery.of(context).size.width * 0.08,
                  fontWeight: FontWeight.w700,
                  color: Colors.black,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                "Votes can be sent to ONLY 1 Community to avoid confusion in enrolling in teams",
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey),
              ),
              const SizedBox(height: 20),

              // ✅ ListView فيها الكروت والراديو براها
              Expanded(
                child: ListView.builder(
                  itemCount: cards.length,
                  itemBuilder: (context, index) {
                    final card = cards[index];
                    return Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: CustomVoteCard(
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
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),

              Padding(
                padding: const EdgeInsets.only(top: 16),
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
                    const SizedBox(height: 12),
                    OutlinedButton(
                      onPressed: () => Navigator.pop(context),
                      style: OutlinedButton.styleFrom(
                        side: BorderSide(color: Colors.grey[300]!),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        minimumSize: const Size(double.infinity, 56),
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
      ),
    );
  }
}
