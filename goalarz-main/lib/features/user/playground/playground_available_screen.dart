import 'package:flutter/material.dart';
import 'package:goalarz/features/user/playground/field_selection_screen.dart';

class PlaygroundAvailableScreen extends StatefulWidget {
  const PlaygroundAvailableScreen({super.key});

  @override
  State<PlaygroundAvailableScreen> createState() =>
      _PlaygroundAvailableScreenState();
}

class _PlaygroundAvailableScreenState extends State<PlaygroundAvailableScreen> {
  int selectedField = 1;
  bool isAvailable = true;

  final List<Map<String, dynamic>> fieldData = [
    {
      "name": "Field 1",
      "image": "assets/images/elnasr.png",
      "ground": "Natural",
      "service": "Football Renting",
      "price": "50 EGP/hr",
      "hours": "2 Hours",
      "available": true,
    },
    {
      "name": "Field 2",
      "image": "assets/images/field1.png",
      "ground": "Artificial",
      "service": "Mini FootBall",
      "price": "70 EGP/hr",
      "hours": "1.5 Hours",
      "available": false,
    },
    {
      "name": "Field 3",
      "image": "assets/images/field1.png",
      "ground": "Hybrid",
      "service": "5-A-Side Football",
      "price": "100 EGP/hr",
      "hours": "3 Hours",
      "available": true,
    },
  ];

  @override
  Widget build(BuildContext context) {
    var current = fieldData[selectedField - 1];
    isAvailable = current["available"];

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const Text(
              "El Nasr Sporting Club",
              style: TextStyle(fontSize: 25, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 20),

            Container(
              width: 170,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(24),
                color: isAvailable
                    ? const Color(0xff07F26D)
                    : const Color(0xffD9D9D9),
              ),
              padding: const EdgeInsets.all(8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    isAvailable ? Icons.check_circle : Icons.cancel,
                    color: Colors.black,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    isAvailable ? "Available Now" : "Unavailable",
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Flexible(
                  child: Text(
                    "5 Al-Montazah Road, Smouha District",
                    style: TextStyle(fontSize: 14, color: Colors.grey),
                    maxLines: 2,
                    softWrap: true,
                  ),
                ),
                Image.asset("assets/images/status.png", height: 30),
              ],
            ),
            const SizedBox(height: 20),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                buildTab("Field 1", 1),
                buildTab("Field 2", 2),
                buildTab("Field 3", 3),
              ],
            ),
            const SizedBox(height: 20),

            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.asset(
                current["image"],
                height: 150,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 20),

            Row(
              children: [
                const Icon(Icons.grass, color: Colors.black),
                const SizedBox(width: 10),
                const Text(
                  "Ground Status",
                  style: TextStyle(fontWeight: FontWeight.w700, fontSize: 16),
                ),
                const SizedBox(width: 10),
                Expanded(child: Divider(color: Colors.grey, thickness: 1)),
                const SizedBox(width: 10),
                Text(current["ground"], style: const TextStyle(fontSize: 16)),
              ],
            ),
            const SizedBox(height: 20),

            const Align(
              alignment: Alignment.center,
              child: Text(
                "Services:",
                style: TextStyle(fontWeight: FontWeight.w700, fontSize: 16),
              ),
            ),
            const SizedBox(height: 8),

            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const Icon(Icons.sports_soccer, color: Colors.black),
                const SizedBox(width: 5),
                Text(
                  current["service"],
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(child: Divider(color: Colors.grey, thickness: 1)),
                const SizedBox(width: 5),
                Text(
                  current["price"],
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),

            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border.all(color: const Color(0xffABABAB)),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Column(
                children: [
                  const Padding(
                    padding: EdgeInsets.only(top: 7, bottom: 5),
                    child: Text(
                      "Minimum Hours Plan:",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    width: double.maxFinite,
                    height: 55,
                    decoration: BoxDecoration(
                      color: const Color(0xFFa8f2c8),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Center(
                      child: Text(
                        current["hours"],
                        style: const TextStyle(
                          fontSize: 25,
                          fontWeight: FontWeight.w600,
                          color: Color(0xff176c4b),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 15),
            const Text(
              "Field Type:",
              style: TextStyle(fontWeight: FontWeight.w700, fontSize: 16),
            ),
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
                border: Border.all(color: Colors.grey[400]!),
              ),
              child: const Padding(
                padding: EdgeInsets.symmetric(vertical: 3.5, horizontal: 25),
                child: Text(
                  "5 vs 5",
                  style: TextStyle(fontWeight: FontWeight.w700, fontSize: 16),
                ),
              ),
            ),
            const SizedBox(height: 15),
            const PriceSwitcher(),
            const SizedBox(height: 90),
          ],
        ),
      ),

      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: SizedBox(
            width: double.infinity,
            height: 55,
            child: ElevatedButton(
              onPressed: isAvailable
                  ? () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) =>
                       FieldSelectionScreen()),
                );
              }
                  : null,
              style: ElevatedButton.styleFrom(
                backgroundColor:
                isAvailable ? const Color(0xFF07F26D) : Colors.grey,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: Text(
                isAvailable ? "Book Now" : "Unavailable",
                style: const TextStyle(
                  fontSize: 18,
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget buildTab(String title, int fieldNumber) {
    bool selected = selectedField == fieldNumber;
    return GestureDetector(
      onTap: () {
        setState(() {
          selectedField = fieldNumber;
        });
      },
      child: Column(
        children: [
          Text(
            title,
            style: TextStyle(
              fontWeight: selected ? FontWeight.bold : FontWeight.w500,
              fontSize: 16,
              color: selected ? Colors.black : Colors.grey,
            ),
          ),
          if (selected)
            Container(
              margin: const EdgeInsets.only(top: 4),
              height: 2,
              width: 60,
              color: const Color(0xFF07F26D),
            ),
        ],
      ),
    );
  }
}

class PriceSwitcher extends StatefulWidget {
  const PriceSwitcher({super.key});

  @override
  State<PriceSwitcher> createState() => _PriceSwitcherState();
}

class _PriceSwitcherState extends State<PriceSwitcher> {
  bool isDay = true;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.black.withOpacity(0.25)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.12),
            blurRadius: 4,
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                isDay ? Icons.wb_sunny_outlined : Icons.nightlight_round,
                size: 20,
                color: Colors.black,
              ),
              const SizedBox(width: 6),
              Text(
                isDay ? "10:00 AM - 5:00 PM" : "5:00 PM - 2:00 AM",
                style: const TextStyle(
                  fontFamily: 'Delight',
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                  color: Colors.black,
                ),
              ),
            ],
          ),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 8.0),
            child: Divider(
              color: Color(0xFFABABAB),
              thickness: 0.8,
              indent: 40,
              endIndent: 40,
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              IconButton(
                onPressed: () => setState(() => isDay = true),
                icon: Icon(
                  Icons.arrow_left,
                  size: 32,
                  color: isDay ? const Color(0xFFABABAB) : Colors.black,
                ),
              ),
              RichText(
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: isDay ? "300 " : "350 ",
                      style: const TextStyle(
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.w700,
                        fontSize: 28,
                        color: Colors.black,
                      ),
                    ),
                    const TextSpan(
                      text: "EGP",
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.w700,
                        fontSize: 22,
                        color: Colors.black,
                      ),
                    ),
                    const TextSpan(
                      text: " / hr",
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.w400,
                        fontSize: 22,
                        color: Color(0xFFABABAB),
                      ),
                    ),
                  ],
                ),
              ),
              IconButton(
                onPressed: () => setState(() => isDay = false),
                icon: Icon(
                  Icons.arrow_right,
                  size: 32,
                  color: isDay ? Colors.black : const Color(0xFFABABAB),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
