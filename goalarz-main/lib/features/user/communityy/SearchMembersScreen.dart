import 'package:flutter/material.dart';

class SearchMembersScreen extends StatefulWidget {
  const SearchMembersScreen({super.key});

  @override
  State<SearchMembersScreen> createState() => _SearchMembersScreenState();
}

class _SearchMembersScreenState extends State<SearchMembersScreen> {
  final TextEditingController searchController = TextEditingController();

  final List<Map<String, dynamic>> friends = [
    {
      "name": "Ahmed_Ziad",
      "image": "assets/images/Ellipse 51.png",
      "type": "checkbox",
      "selected": false,
    },
    {
      "name": "Ahmed_Marawan",
      "image": "assets/images/Ellipse 51.png",
      "invited": false,
    },
    {
      "name": "Ahmed_ElSheikh",
      "image": "assets/images/Ellipse 51.png",
      "invited": false,
    },
    {
      "name": "Ahmed_Eid",
      "image": "assets/images/Ellipse 51.png",
      "invited": false,
    },
    {
      "name": "Ahmed_Mamdouh",
      "image": "assets/images/Ellipse 51.png",
      "invited": false,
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
          onPressed: () {
            final selected = friends
                .where((f) => f["selected"] == true)
                .toList();
            Navigator.pop(context, selected);
          },
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              controller: searchController,
              onChanged: (val) => setState(() {}),
              decoration: InputDecoration(
                hintText: "Search by Community",
                prefixIcon: const Icon(
                  Icons.search,
                  color: Colors.black45,
                  size: 22,
                ),
                suffixIcon: searchController.text.isNotEmpty
                    ? IconButton(
                        icon: const Icon(
                          Icons.close,
                          color: Colors.black45,
                          size: 20,
                        ),
                        onPressed: () {
                          setState(() {
                            searchController.clear();
                          });
                        },
                      )
                    : null,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: const BorderSide(
                    color: Color(0xffE0E0E0),
                    width: 1,
                  ),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: const BorderSide(
                    color: Color(0xffE0E0E0),
                    width: 1,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            Expanded(
              child: ListView.builder(
                itemCount: friends.length,
                itemBuilder: (context, index) {
                  final friend = friends[index];

                  if (searchController.text.isNotEmpty &&
                      !friend["name"].toLowerCase().contains(
                        searchController.text.toLowerCase(),
                      )) {
                    return const SizedBox.shrink();
                  }

                  return Container(
                    margin: const EdgeInsets.only(bottom: 10),
                    padding: const EdgeInsets.symmetric(
                      vertical: 10,
                      horizontal: 12,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color: const Color(0xffE0E0E0),
                        width: 1,
                      ),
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
                              fontSize: 15,
                              color: Colors.black,
                            ),
                          ),
                        ),

                        if (friend["type"] == "checkbox")
                          Checkbox(
                            activeColor: const Color(0xff03BC3E),
                            value: friend["selected"],
                            onChanged: (val) {
                              setState(() {
                                friend["selected"] = val!;
                              });
                            },
                          )
                        else if (friend["invited"] == true)
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              border: Border.all(
                                color: const Color(0xffE0E0E0),
                                width: 1,
                              ),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: const Text(
                              "Invitation sent",
                              style: TextStyle(
                                color: Colors.black38,
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          )
                        else
                          ElevatedButton(
                            onPressed: () {
                              setState(() {
                                friend["invited"] = true;
                              });
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xff025939),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(20),
                              ),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 18,
                                vertical: 6,
                              ),
                              minimumSize: const Size(0, 32),
                            ),
                            child: const Text(
                              "Invite",
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w500,
                                color: Colors.white,
                              ),
                            ),
                          ),
                      ],
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 10),

            OutlinedButton(
              onPressed: () {
                final selected = friends
                    .where((f) => f["selected"] == true)
                    .toList();
                Navigator.pop(context, selected);
              },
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
