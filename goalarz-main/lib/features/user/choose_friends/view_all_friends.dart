import 'package:flutter/material.dart';
import 'package:goalarz/features/user/choose_friends/team_confirm_screen.dart';

class FriendsListScreen extends StatefulWidget {
  @override
  _FriendsListScreenState createState() => _FriendsListScreenState();
}

class _FriendsListScreenState extends State<FriendsListScreen> {
  Set<String> selectedFriends = {};

  final List<Map<String, dynamic>> friends = [
    {'name': 'Ahmed_Zed', 'image': 'https://i.pravatar.cc/150?img=1'},
    {'name': 'Ahmed_Marawan', 'image': 'https://i.pravatar.cc/150?img=2'},
    {'name': 'Ahmed_ElSheikh', 'image': 'https://i.pravatar.cc/150?img=3'},
    {'name': 'Ahmed_Eid', 'image': 'https://i.pravatar.cc/150?img=4'},
    {'name': 'Ahmed_Mamdouh', 'image': 'https://i.pravatar.cc/150?img=5'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      backgroundColor: Color(0xfffafafa),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 10),
            Expanded(
              child: ListView.builder(
                itemCount: friends.length,
                itemBuilder: (context, index) {
                  final friend = friends[index];
                  final isSelected = selectedFriends.contains(friend['name']);
                  return ListTile(
                    leading: CircleAvatar(
                      backgroundImage: NetworkImage(friend['image']),
                    ),
                    title: Text(
                      friend['name'],
                      style: TextStyle(color: Colors.black),
                    ),
                    trailing: Checkbox(
                      value: isSelected,
                      activeColor: Colors.green,
                      onChanged: (value) {
                        setState(() {
                          if (value == true) {
                            selectedFriends.add(friend['name']);
                          } else {
                            selectedFriends.remove(friend['name']);
                          }
                        });
                      },
                    ),
                  );
                },
              ),
            ),
            SizedBox(height: 16),
            OutlinedButton(
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => TeamConfirmScreen(
                    selectedFriends: selectedFriends.toList(),
                  ),
                ),
              ),
              style: OutlinedButton.styleFrom(
                side: BorderSide(color: Colors.grey[300]!),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                padding: EdgeInsets.symmetric(vertical: 18),
                minimumSize: Size(double.infinity, 56),
              ),
              child: Text(
                "Done",
                style: TextStyle(fontSize: 18, color: Colors.grey[700]),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
