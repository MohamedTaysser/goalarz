import 'package:flutter/material.dart';
import 'package:goalarz/features/user/balance/send_balance_friend_screen.dart';
import '../balance/recharge_wallet_screen.dart';
import '../navigation/main_navigation_screen.dart';
import 'friends_list_screen.dart';

class MyProfileScreen extends StatelessWidget {
  const MyProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Stack(
                clipBehavior: Clip.none,
                children: [
                  Container(
                    height: 120,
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
                    top: 5,
                    child: IconButton(
                      onPressed: () {
                        Navigator.pushAndRemoveUntil(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                MainNavigationScreen(initialIndex: 3),
                          ),
                          (route) => false,
                        );
                      },
                      icon: Icon(Icons.arrow_back_ios),
                    ),
                  ),
                  Positioned(
                    top: 120 - 62.3,
                    left: 0,
                    right: 0,
                    child: Center(
                      child: Container(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.2),
                              blurRadius: 8,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: CircleAvatar(
                          radius: 62.3,
                          backgroundColor: Colors.white,
                          child: CircleAvatar(
                            radius: 60,
                            backgroundImage: const AssetImage(
                              'assets/images/image.png',
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 80),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _buildSummaryItem(
                      'Wallet Ballance',
                      '600',
                      'EGP',
                      icon: Icons.wallet,
                    ),
                    _buildVerticalDivider(),
                    _buildSummaryItem(
                      'Communities',
                      '4',
                      '',
                      icon: Icons.groups,
                    ),
                    _buildVerticalDivider(),
                    _buildSummaryItem(
                      'Matches',
                      '5',
                      '',
                      icon: Icons.sports_soccer,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 48),
              _buildActionButtons(context),
              Divider(),
              Padding(
                padding: const EdgeInsets.all(17.0),
                child: Row(
                  children: [
                    Icon(Icons.emoji_events_outlined, size: 35),
                    Text(
                      " Progress",
                      style: TextStyle(
                        fontSize: 25,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
              _buildProgressCard(),

              const SizedBox(height: 48),
              _buildFriendsSection(context),

              const SizedBox(height: 48),
              _buildActivitiesSection(),

              const SizedBox(height: 48),
              _buildJoinedDate(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSummaryItem(
    String title,
    String value,
    String unit, {
    required IconData icon,
  }) {
    return Column(
      children: [
        Icon(icon, size: 28, color: const Color(0xFF025939)),
        const SizedBox(height: 8),
        Text(
          title,
          style: const TextStyle(fontSize: 14, color: Color(0xFF121212)),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Text(
              value,
              style: const TextStyle(
                fontFamily: 'Delight',
                fontSize: 24,
                fontWeight: FontWeight.w600,
              ),
            ),
            if (unit.isNotEmpty)
              Text(
                ' $unit',
                style: const TextStyle(fontSize: 16, color: Color(0xFFABABAB)),
              ),
          ],
        ),
      ],
    );
  }

  Widget _buildVerticalDivider() {
    return Container(width: 0.5, height: 41, color: const Color(0xFFABABAB));
  }

  Widget _buildActionButtons(context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        children: [
          _buildPrimaryButton(
            context,
            "Recharge Wallet",
            Icons.refresh_outlined,
          ),
          const SizedBox(height: 16),
          _buildOutlineButton(
            context,
            'Send Balance',
            Icons.account_balance_wallet_outlined,
          ),
        ],
      ),
    );
  }

  Widget _buildPrimaryButton(context, String text, IconData icon) {
    return InkWell(
      onTap: () {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => RechargeWalletScreen()),
        );
      },
      child: Container(
        height: 56,
        width: double.infinity,
        decoration: BoxDecoration(
          color: const Color(0xFF07F26D),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: Colors.black),
            const SizedBox(width: 16),
            Text(
              text,
              style: const TextStyle(
                fontFamily: 'Delight',
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Colors.black,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOutlineButton(context, String text, IconData icon) {
    return InkWell(
      onTap: () {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => SendBalanceFriendScreen()),
        );
      },
      child: Container(
        height: 56,
        width: double.infinity,
        decoration: BoxDecoration(
          border: Border.all(color: Colors.black26, width: 0.5),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: Colors.black, size: 20),
            const SizedBox(width: 16),
            Text(
              text,
              style: const TextStyle(
                fontFamily: 'Delight',
                fontSize: 16,
                color: Colors.black,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProgressCard() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Stack(
        children: [
          Container(
            height: 135,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0x40039542), Color(0x4007F26D)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              border: Border.all(color: const Color(0xFF025939), width: 0.5),
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          Positioned(
            top: 16,
            left: 24,
            right: 24,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'You’re 5 more matches away from receiving a gift!',
                  style: TextStyle(
                    fontFamily: 'Delight',
                    fontSize: 22,
                    color: Color(0xFF025939),
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Progress',
                      style: TextStyle(
                        fontSize: 25,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Container(
                      width: 129.5,
                      height: 0.5,
                      color: const Color(0x40121212),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFriendsSection(context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.people, size: 32),
              const SizedBox(width: 24),
              const Text(
                'Friends',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.w600),
              ),
            ],
          ),
          SizedBox(height: 25),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18),
            child: InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => FriendsListProfileScreen(),
                  ),
                );
              },
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    '16 friends',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.w600),
                  ),
                  Icon(Icons.arrow_forward_ios_sharp),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),
          Container(
            width: double.infinity,
            height: 0.5,
            color: const Color(0x40121212),
          ),
        ],
      ),
    );
  }

  Widget _buildActivitiesSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Activities',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 16),
          _buildActivityCard(),
          const SizedBox(height: 16),
          Container(
            width: double.infinity,
            height: 0.5,
            color: const Color(0x40121212),
          ),
        ],
      ),
    );
  }

  Widget _buildActivityCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0x40121212), width: 0.5),
        boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 4)],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Text('Match:', style: TextStyle(fontSize: 14)),
                  SizedBox(width: 8),
                  Container(
                    width: 26,
                    height: 26,
                    color: const Color(0xFF022624),
                    child: const Icon(
                      Icons.check,
                      color: Colors.white,
                      size: 16,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 16),
          Divider(color: Color(0xFFD9D9D9), thickness: 0.5),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('El Nasr Sporting Club', style: TextStyle(fontSize: 16)),
              Text('3:00 PM', style: TextStyle(color: Color(0xFFABABAB))),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Container(
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0x80039542), Color(0x8007F26D)],
                  ),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  '12:00 PM - 3:00 PM',
                  style: TextStyle(color: Color(0xFF025939), fontSize: 14),
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: Colors.transparent,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Color(0xFF025939)),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 14,
                      height: 14,
                      decoration: BoxDecoration(
                        color: Color(0xFF025939),
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.black, width: 1.5),
                      ),
                    ),
                    SizedBox(width: 8),
                    Text('Done', style: TextStyle(color: Color(0xFF025939))),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildJoinedDate() {
    return Column(
      children: [
        Image(
          image: AssetImage("assets/images/logo.png"),
          color: Colors.grey,
          height: 17,
        ),
        const SizedBox(height: 8),
        const Text(
          'Joined in 15 Sept 2025',
          style: TextStyle(fontSize: 16, color: Colors.black26),
        ),
      ],
    );
  }
}
