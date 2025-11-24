import 'package:flutter/material.dart';
import 'package:goalarz/features/user/reservations/flash_details_screen.dart';
import '../market_place/custom_recently_card.dart';
import '../market_place/market_place_offer_screen2.dart.dart';

class FScreen1 extends StatelessWidget {
  const FScreen1({super.key});

  final List<String> selectedImages = const [
    "https://cdn-icons-png.flaticon.com/512/147/147144.png",
    "https://cdn-icons-png.flaticon.com/512/147/147140.png",
    "https://cdn-icons-png.flaticon.com/512/147/147142.png",
    "https://cdn-icons-png.flaticon.com/512/147/147145.png",
    "https://cdn-icons-png.flaticon.com/512/147/147148.png",
  ];

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            decoration: BoxDecoration(
              color: const Color(0xffbeedd2),
              borderRadius: BorderRadius.circular(16),
            ),
            padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
            child: Column(
              children: [
                const Text(
                  "Recently Offered:",
                  style: TextStyle(
                    fontFamily: 'Delight',
                    fontWeight: FontWeight.w600,
                    fontSize: 22,
                    color: Color(0xff025939),
                  ),
                ),
                const SizedBox(height: 16),
                CustomRecentlyCard(
                  imgPath: "assets/images/elnasr.png",
                  title: "El Nasr Sporting Club",
                  day: "Monday - 15 December 2025",
                  color: const Color(0xffe5fcef),
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        color: const Color(0xffd5f5e3),
                        border: Border.all(color: const Color(0xff07F26D)),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      padding: const EdgeInsets.all(12),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(
                          selectedImages.length,
                              (i) => Padding(
                            padding:
                            const EdgeInsets.symmetric(horizontal: 3),
                            child: _buildTeamMember(selectedImages[i]),
                          ),
                        ),
                      ),
                    ),
                    const Divider(color: Color(0xffE0E0E0)),
                    TextButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const FlashDetailsScreen(),
                          ),
                        );
                      },
                      child: const Text(
                        "View Details",
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: Colors.black,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 30),
          const Text(
            "More Flash Players",
            style: TextStyle(
              fontFamily: 'Delight',
              fontWeight: FontWeight.w600,
              fontSize: 22,
              color: Color(0xff025939),
            ),
          ),
          const SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              children: List.generate(3, (index) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: CustomRecentlyCard(
                    imgPath: "assets/images/elnasr.png",
                    title: "El Nasr Sporting Club",
                    day: "Monday - 15 December 2025",
                    color: const Color(0xffe5fcef),
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          color: const Color(0xffd5f5e3),
                          border:
                          Border.all(color: const Color(0xff07F26D)),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        padding: const EdgeInsets.all(12),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: List.generate(
                            selectedImages.length,
                                (i) => Padding(
                              padding:
                              const EdgeInsets.symmetric(horizontal: 3),
                              child: _buildTeamMember(selectedImages[i]),
                            ),
                          ),
                        ),
                      ),
                      const Divider(color: Color(0xffE0E0E0)),
                      TextButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                              const MarketPlaceOfferScreen2(),
                            ),
                          );
                        },
                        child: const Text(
                          "View Details",
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: Colors.black,
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              }),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTeamMember(String imageUrl) {
    return CircleAvatar(
      radius: 18,
      backgroundColor: Colors.white,
      backgroundImage: NetworkImage(imageUrl),
    );
  }
}
