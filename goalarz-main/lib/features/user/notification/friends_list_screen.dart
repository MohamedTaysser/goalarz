import 'package:flutter/material.dart';


class FriendsListProfileScreen extends StatelessWidget {
  const FriendsListProfileScreen({super.key});

  // بيانات وهمية (يمكنك استبدالها بـ API)
  final List<Map<String, String>> friends = const [
    {'name': 'Ahmed_Ziad', 'image': 'assets/images/friend1.png'},
    {'name': 'Sara_Mohamed', 'image': 'assets/images/friend2.png'},
    {'name': 'Omar_Khalid', 'image': 'assets/images/friend3.png'},
    {'name': 'Laila_Ahmed', 'image': 'assets/images/friend4.png'},
    {'name': 'Hassan_Ali', 'image': 'assets/images/friend5.png'},
    {'name': 'Nour_Eslam', 'image': 'assets/images/friend6.png'},
    {'name': 'Youssef_Mostafa', 'image': 'assets/images/friend7.png'},
    {'name': 'Fatma_Sayed', 'image': 'assets/images/friend8.png'},
    {'name': 'Khaled_Ibrahim', 'image': 'assets/images/friend9.png'},
    {'name': 'Mariam_Hassan', 'image': 'assets/images/friend10.png'},
    {'name': 'Tarek_Abdel', 'image': 'assets/images/friend11.png'},
    {'name': 'Rana_Mahmoud', 'image': 'assets/images/friend12.png'},
    {'name': 'Amr_Zaki', 'image': 'assets/images/friend13.png'},
    {'name': 'Dina_Samir', 'image': 'assets/images/friend14.png'},
    {'name': 'Mina_Wael', 'image': 'assets/images/friend15.png'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
      body: SafeArea(
        child: Column(
          children: [
            Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  height: 100,
                  decoration: const BoxDecoration(
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(15),
                      bottomRight: Radius.circular(15),
                    ),
                    gradient: LinearGradient(
                      colors: [Color(0xff04BF56), Color(0xff025939)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                  ),
                ),

                Positioned(
                  left: 5,
                  top: 4,
                  child: IconButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    icon: Icon(Icons.arrow_back_ios),
                  ),
                ),
                Positioned(
                  top: 20,
                  left: 0,
                  right: 0,
                  child: Center(
                    child: Text(
                      "Friends",
                      style: TextStyle(fontSize: 22, fontWeight: FontWeight.w300),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            // "16 Friends" Title
            const Text(
              '16 Friends',
              style: TextStyle(
                fontFamily: 'Delight',
                fontSize: 32,
                fontWeight: FontWeight.w700,
                color: Color(0xFF121212),
              ),
            ),

            const SizedBox(height: 32),

            // Friends List
            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                itemCount: friends.length,
                separatorBuilder: (_, __) => const SizedBox(height: 23),
                itemBuilder: (context, index) {
                  final friend = friends[index];
                  return _buildFriendRow(
                    name: friend['name']!,
                    imagePath: friend['image']!,
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  // MARK: - Header
  Widget _buildHeader(BuildContext context) {
    return Container(
      height: 129,
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
          colors: [Color(0xFF04BF56), Color(0xFF025939)],
          stops: [0.5059, 1.435],
        ),
      ),
      child: Stack(
        children: [
          // Back Button
          Positioned(
            left: 24,
            top: 24,
            child: IconButton(
              icon: Transform(
                alignment: Alignment.center,
                transform: Matrix4.rotationY(3.14159), // Flip arrow
                child: const Icon(
                  Icons.arrow_back_ios,
                  size: 20,
                  color: Colors.black,
                ),
              ),
              onPressed: () => Navigator.pop(context),
            ),
          ),

          // Title "Friends"
          const Positioned(
            left: 0,
            right: 0,
            top: 48,
            child: Text(
              'Friends',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: 'Delight',
                fontSize: 22,
                fontWeight: FontWeight.w300,
                color: Color(0xFF121212),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // MARK: - Friend Row
  Widget _buildFriendRow({required String name, required String imagePath}) {
    return Row(
      children: [
        // Profile Image
        CircleAvatar(
          radius: 24,
          backgroundImage: AssetImage(imagePath),
          onBackgroundImageError: (_, __) {
            // Fallback if image not found
          },
          child: const Icon(Icons.person, size: 30, color: Colors.white),
        ),

        const SizedBox(width: 16),

        // Name
        Expanded(
          child: Text(
            name,
            style: const TextStyle(
              fontFamily: 'Poppins',
              fontSize: 16,
              fontWeight: FontWeight.w500,
              color: Color(0xFF121212),
            ),
          ),
        ),

        // More Options (3 dots)
        _buildMoreButton(),
      ],
    );
  }

  // MARK: - More Button (3 dots)
  Widget _buildMoreButton() {
    return PopupMenuButton<String>(
      icon: const Icon(Icons.more_horiz, color: Colors.black, size: 20),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      itemBuilder: (context) => [
        const PopupMenuItem(value: 'view', child: Text('View Profile')),
        const PopupMenuItem(value: 'remove', child: Text('Remove Friend')),
        const PopupMenuItem(value: 'block', child: Text('Block')),
      ],
      onSelected: (value) {
        // Handle actions
        print('Selected: $value');
      },
    );
  }
}
