import 'package:flutter/material.dart';
import 'market_place_offer_screen.dart';
import 'custom_recently_card.dart';

class Reservations extends StatelessWidget {
  const Reservations({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: double.infinity,
            decoration: BoxDecoration(
              color: const Color(0xffbeedd2),
              borderRadius: BorderRadius.circular(16),
            ),
            padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Recently Offer:",
                  style: TextStyle(
                    fontFamily: 'Delight',
                    fontWeight: FontWeight.w600,
                    fontSize: 22,
                  ),
                ),
                const SizedBox(height: 20),
                SizedBox(
                  height: 390,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    physics: const BouncingScrollPhysics(),
                    itemCount: 10,
                    separatorBuilder: (context, index) => const SizedBox(width: 16),
                    itemBuilder: (context, index) {
                      return SizedBox(
                        width: 275, // ✅ عرض كل كارت
                        child: CustomRecentlyCard(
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
                              child: const Center(
                                child: Text(
                                  "12:00 PM - 3:00 PM",
                                  style: TextStyle(
                                    fontSize: 16,
                                    color: Color(0xff025939),
                                    fontWeight: FontWeight.w600,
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
                                    builder: (_) => const MarketPlaceOfferScreen(),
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
                    },
                  ),
                ),
              ],
            ),
          ),

        ],
      ),
    );
  }
}
