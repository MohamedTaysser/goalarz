import 'package:flutter/material.dart';
import 'package:goalarz/features/user/communityy/community/presentation/widgets/team_box.dart';

class FlashPlayerDetailsScreen extends StatelessWidget {
  const FlashPlayerDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffFAFAFA),
      appBar: AppBar(
        backgroundColor: const Color(0xffFAFAFA),
        elevation: 0,
        leading: IconButton(
          onPressed: () => Navigator.of(context, rootNavigator: true).pop(),
          icon: const Icon(Icons.arrow_back, color: Colors.black),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(color: Colors.grey.shade300),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const Text(
                "Need players for an ongoing match:",
                style: TextStyle(
                  color: Colors.black87,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 10),
              const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.location_on_outlined, color: Colors.black),
                  SizedBox(width: 6),
                  Text(
                    "El Nasr Sporting Club",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.calendar_today_outlined,
                    color: Colors.black,
                    size: 18,
                  ),
                  SizedBox(width: 6),
                  Text(
                    "Monday - 15 December 2025",
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Container(
                width: 250,
                padding: const EdgeInsets.symmetric(
                  vertical: 10,
                  horizontal: 20,
                ),
                decoration: BoxDecoration(
                  color: const Color.fromARGB(255, 175, 239, 203),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: const Color(0xff03BC3E)),
                ),
                child: const Center(
                  child: Text(
                    "12:00 PM - 3:00 PM",
                    style: TextStyle(
                      color: Color(0xff025939),
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 14),
              Container(
                padding: const EdgeInsets.symmetric(
                  vertical: 8,
                  horizontal: 20,
                ),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: Colors.grey.shade400),
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Image(
                      image: AssetImage("assets/images/Vector.png"),
                      width: 30,
                    ),
                    SizedBox(width: 8),
                    Text(
                      "5 vs 5",
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 15,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 30),
              const Text(
                "First Team",
                style: TextStyle(color: Colors.black, fontSize: 16),
              ),
              const SizedBox(height: 12),
              const TeamBox(),
              const SizedBox(height: 30),
              const Text(
                "Second Team",
                style: TextStyle(color: Colors.black, fontSize: 16),
              ),
              const SizedBox(height: 12),
              const TeamBox(),
            ],
          ),
        ),
      ),
    );
  }
}
