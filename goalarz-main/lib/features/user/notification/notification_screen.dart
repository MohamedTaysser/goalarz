import 'package:flutter/material.dart';
import '../communityy/ChatScreen.dart';
import '../reservations/reservation_details_screen.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final double titleSize = (size.width * 0.045).clamp(14, 18);
    final double spacing = size.height * 0.02;

    return Scaffold(
      backgroundColor: const Color(0xffFAFAFA),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(
            horizontal: size.width * 0.05,
            vertical: size.height * 0.025,
          ),
          child: Column(
            children: [
              _buildMatchNotification(size,context),
              SizedBox(height: spacing),
              Divider(color: Colors.grey.shade400, indent: size.width * 0.2, endIndent: size.width * 0.2),
              SizedBox(height: spacing),
              _buildInviteNotification(size),
              SizedBox(height: spacing * 1.2),
              Divider(color: Colors.grey.shade400, indent: size.width * 0.2, endIndent: size.width * 0.2),
              SizedBox(height: spacing * 1.2),
              _buildCancelledNotification(size),
              Divider(color: Colors.grey.shade400, indent: size.width * 0.2, endIndent: size.width * 0.2),
              SizedBox(height: spacing * 1.5),
              _buildApprovedWithCommunityCard(context, size),
            ],
          ),
        ),
      ),
    );
  }

  // 🏟️ إشعار المباراة القادمة
  Widget _buildMatchNotification(Size size,context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text(
                'A match is approaching in less than 48 hrs. Get warming up!',
                style: TextStyle(
                  fontFamily: 'Delight',
                  fontSize: (size.width * 0.04).clamp(13, 16),
                  color: const Color(0xFF121212),
                  height: 1.25,
                ),
              ),
            ),
            Text(
              'Just Now',
              style: TextStyle(
                fontFamily: 'Outfit',
                fontSize: (size.width * 0.03).clamp(11, 13),
                fontWeight: FontWeight.w500,
                color: const Color(0xFFB4B9C1),
              ),
            ),
          ],
        ),
        SizedBox(height: size.height * 0.02),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Container(
                height: size.height * 0.22,
                padding: EdgeInsets.only(right: size.width * 0.05),
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(
                    color: const Color(0x40121212),
                    width: 0.5,
                  ),
                  borderRadius: BorderRadius.circular(10),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.12),
                      blurRadius: 4,
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    ClipRRect(
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(10),
                        bottomLeft: Radius.circular(10),
                      ),
                      child: Image.asset(
                        'assets/images/elnasr.png',
                        width: size.width * 0.4,
                        height: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),
                    SizedBox(width: size.width * 0.05),
                    Expanded(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'El Nasr Sporting Club',
                            style: TextStyle(
                              fontFamily: 'Delight',
                              fontSize: (size.width * 0.04).clamp(14, 18),
                              fontWeight: FontWeight.w600,
                              color: const Color(0xFF121212),
                            ),
                          ),
                          SizedBox(height: size.height * 0.015),
                          Divider(
                            color: const Color(0x40121212),
                            thickness: 0.5,
                            endIndent: size.width * 0.25,
                          ),
                          SizedBox(height: size.height * 0.02),
                          InkWell(
                            onTap: (){
                              Navigator.push(context, MaterialPageRoute(builder: (context) => ReservationDetailsScreen(),));
                            },
                            child: Center(
                              child: Text(
                                'View Details',
                                style: TextStyle(
                                  fontFamily: 'Delight',
                                  fontSize: (size.width * 0.035).clamp(12, 15),
                                  color: const Color(0xFF121212),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            IconButton(
              onPressed: () {},
              icon: const Icon(Icons.more_horiz, color: Colors.black54),
            ),
          ],
        ),
      ],
    );
  }

  // 🧍‍♂️ إشعار الدعوة للمجتمع
  Widget _buildInviteNotification(Size size) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const CircleAvatar(
          radius: 28,
          backgroundImage: AssetImage('assets/images/profile.png'),
        ),
        SizedBox(width: size.width * 0.04),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Ahmed_ELSheikh invited you to El 7areefa community',
                style: TextStyle(
                  fontFamily: 'Delight',
                  fontSize: (size.width * 0.035).clamp(12, 15),
                  fontWeight: FontWeight.w500,
                  color: const Color(0xFF121212),
                  height: 1.25,
                ),
              ),
              SizedBox(height: size.height * 0.025),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Accept",
                    style: TextStyle(
                      fontSize: (size.width * 0.04).clamp(13, 16),
                      fontWeight: FontWeight.w700,
                      color: const Color(0xFF025939),
                    ),
                  ),
                  Text(
                    "Decline",
                    style: TextStyle(
                      fontSize: (size.width * 0.04).clamp(13, 16),
                      fontWeight: FontWeight.w700,
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(top: 4),
          child: Text(
            '1m ago.',
            style: TextStyle(
              fontSize: (size.width * 0.03).clamp(11, 13),
              color: const Color(0xFFB4B9C1),
            ),
          ),
        ),
      ],
    );
  }

  // ❌ إشعار الإلغاء
  Widget _buildCancelledNotification(Size size) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Text(
            'Your match at El Nasr Sporting Club got cancelled. Your portion shall be redeemed within 24 hrs.',
            style: TextStyle(
              fontSize: (size.width * 0.035).clamp(12, 15),
              color: const Color(0xFF121212),
              height: 1.25,
            ),
          ),
        ),
        Padding(
          padding: EdgeInsets.only(left: size.width * 0.02),
          child: Text(
            '1m ago.',
            style: TextStyle(
              fontSize: (size.width * 0.03).clamp(11, 13),
              color: const Color(0xFFB4B9C1),
            ),
          ),
        ),
      ],
    );
  }

  // ✅ إشعار الانضمام إلى المجتمع
  Widget _buildApprovedWithCommunityCard(BuildContext context, Size size) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          'Your request to join El 7areefa has been approved!',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: (size.width * 0.037).clamp(13, 16),
            color: const Color(0xFF121212),
            height: 1.3,
          ),
        ),
        SizedBox(height: size.height * 0.03),
        InkWell(
          onTap: () {
            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(builder: (_) => const ChatScreen()),
                  (route) => false,
            );
          },
          borderRadius: BorderRadius.circular(12),
          child: Container(
            height: size.height * 0.2,
            width: double.infinity,
            decoration: BoxDecoration(
              color: const Color(0xffD5A504),
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 6,
                  offset: const Offset(0, 2),
                ),
              ],
              image: const DecorationImage(
                image: AssetImage("assets/images/football.png"),
                fit: BoxFit.cover,
                opacity: 0.1,
              ),
            ),
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "El 7areefa",
                    style: TextStyle(
                      fontSize: (size.width * 0.06).clamp(18, 22),
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(height: size.height * 0.015),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: const [
                        Icon(Icons.circle, color: Color(0xff025939), size: 10),
                        SizedBox(width: 4),
                        Text(
                          "5 Online",
                          style: TextStyle(
                            color: Color(0xff025939),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        SizedBox(height: size.height * 0.01),
        Align(
          alignment: Alignment.centerRight,
          child: Text(
            '1m ago.',
            style: TextStyle(
              fontSize: (size.width * 0.03).clamp(11, 13),
              color: const Color(0xFFB4B9C1),
            ),
          ),
        ),
      ],
    );
  }
}
