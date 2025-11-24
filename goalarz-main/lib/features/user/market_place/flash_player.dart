import 'package:flutter/material.dart';
import 'custom_recently_card.dart';
import 'market_place_offer_screen2.dart.dart';

class FlashPlayer extends StatelessWidget {
  const FlashPlayer({super.key});

  final List<String> selectedImages = const [
    "https://i.pravatar.cc/150?img=11",
    "https://i.pravatar.cc/150?img=12",
    "https://i.pravatar.cc/150?img=13",
    "https://i.pravatar.cc/150?img=14",
    "https://i.pravatar.cc/150?img=15",
  ];

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: const Color(0xffFAFAFA),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            double maxW = constraints.maxWidth;
            double maxH = constraints.maxHeight;

            // ⚙️ نسب قياسية حسب حجم الشاشة
            double titleSize = (maxW * 0.055).clamp(18, 24);
            double subtitleSize = (maxW * 0.035).clamp(12, 16);
            double cardHeight = (maxH * 0.55).clamp(370, 420);
            double imageHeight = (maxH * 0.23).clamp(140, 180);
            double avatarRadius = (maxW * 0.05).clamp(18, 22);

            return SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: EdgeInsets.symmetric(
                horizontal: maxW * 0.05,
                vertical: maxH * 0.03,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Recently Offered:",
                    style: TextStyle(
                      fontFamily: 'Delight',
                      fontWeight: FontWeight.w700,
                      fontSize: titleSize,
                      color: const Color(0xFF025939),
                    ),
                  ),
                  SizedBox(height: maxH * 0.02),

                  // 🔹 Scroll للكروت
                  SizedBox(
                    height: cardHeight,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      physics: const BouncingScrollPhysics(),
                      itemCount: 5,
                      separatorBuilder: (context, index) =>
                          SizedBox(width: maxW * 0.04),
                      itemBuilder: (context, index) {
                        return Container(
                          width: maxW * 0.75,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: const Color(0xFFE0E0E0)),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.05),
                                blurRadius: 6,
                                offset: const Offset(0, 3),
                              ),
                            ],
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              /// 🏟️ صورة الملعب
                              ClipRRect(
                                borderRadius: const BorderRadius.only(
                                  topLeft: Radius.circular(12),
                                  topRight: Radius.circular(12),
                                ),
                                child: Image.asset(
                                  "assets/images/elnasr.png",
                                  width: double.infinity,
                                  height: imageHeight,
                                  fit: BoxFit.cover,
                                ),
                              ),

                              Padding(
                                padding: EdgeInsets.symmetric(
                                  horizontal: maxW * 0.04,
                                  vertical: maxH * 0.015,
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    /// 🏷️ اسم النادي
                                    Text(
                                      "El Nasr Sporting Club",
                                      style: TextStyle(
                                        fontWeight: FontWeight.w700,
                                        fontSize:
                                        (maxW * 0.045).clamp(16, 20),
                                        color: Colors.black,
                                      ),
                                    ),
                                    SizedBox(height: maxH * 0.01),

                                    /// 🕒 التاريخ
                                    Row(
                                      children: [
                                        Icon(Icons.access_time,
                                            size: (maxW * 0.045).clamp(16, 20),
                                            color: Colors.black),
                                        const SizedBox(width: 6),
                                        Text(
                                          "Monday - 15 December 2025",
                                          style: TextStyle(
                                            fontSize: subtitleSize,
                                            fontWeight: FontWeight.w400,
                                            color: Colors.black,
                                          ),
                                        ),
                                      ],
                                    ),
                                    SizedBox(height: maxH * 0.02),

                                    /// 👥 صور الفريق داخل إطار أخضر
                                    Container(
                                      decoration: BoxDecoration(
                                        color: const Color(0xffE5FCEF),
                                        border: Border.all(
                                            color: const Color(0xff07F26D)),
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      padding: EdgeInsets.symmetric(
                                          vertical: maxH * 0.015,
                                          horizontal: maxW * 0.02),
                                      child: Row(
                                        mainAxisAlignment:
                                        MainAxisAlignment.center,
                                        children: List.generate(
                                          selectedImages.length,
                                              (i) => Padding(
                                            padding: EdgeInsets.symmetric(
                                                horizontal: maxW * 0.01),
                                            child: CircleAvatar(
                                              radius: avatarRadius,
                                              backgroundColor: Colors.white,
                                              backgroundImage: NetworkImage(
                                                  selectedImages[i]),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                    SizedBox(height: maxH * 0.02),

                                    /// ⏰ الوقت
                                    Container(
                                      width: double.infinity,
                                      padding: EdgeInsets.symmetric(
                                          vertical: maxH * 0.018),
                                      decoration: BoxDecoration(
                                        color: const Color(0xffC8F5DC),
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      child: Center(
                                        child: Text(
                                          "12:00 PM - 3:00 PM",
                                          style: TextStyle(
                                            color: Colors.black,
                                            fontSize:
                                            (maxW * 0.04).clamp(14, 18),
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ),
                                    ),

                                    SizedBox(height: maxH * 0.015),

                                    /// 🔘 View Details
                                    Center(
                                      child: TextButton(
                                        onPressed: () {
                                          Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                              builder: (_) =>
                                              const MarketPlaceOfferScreen2(),
                                            ),
                                          );
                                        },
                                        child: Text(
                                          "View Details",
                                          style: TextStyle(
                                            fontSize:
                                            (maxW * 0.038).clamp(13, 16),
                                            fontWeight: FontWeight.w600,
                                            color: Colors.black,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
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
            );
          },
        ),
      ),
    );
  }
}
