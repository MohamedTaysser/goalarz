import 'package:flutter/material.dart';
import '../reservation/add_reservation_screen.dart';

class FieldTab extends StatelessWidget {
  FieldTab({super.key});

  final List<Map<String, dynamic>> timeSlots = [
    {"time": "10:00 AM - 12:00 PM", "available": true},
    {"time": "12:00 PM - 2:00 PM", "available": true},
    {"time": "2:00 PM - 4:00 PM", "available": false},
    {"time": "4:00 PM - 6:00 PM", "available": false},
    {"time": "6:00 PM - 8:00 PM", "available": true},
    {"time": "8:00 PM - 10:00 PM", "available": false},
  ];

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.asset(
              "assets/images/field1.png",
              height: 200,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: 24),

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
              const Text('Natural', style: TextStyle(fontSize: 16)),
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
              const Text(
                'Foot Ball Renting',
                style: TextStyle(fontWeight: FontWeight.w700, fontSize: 16),
              ),
              const SizedBox(width: 10),
              Expanded(child: Divider(color: Colors.grey, thickness: 1)),
              const SizedBox(width: 5),
              const Text(
                "50 EGP /hr",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w400),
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
                  child: const Center(
                    child: Text(
                      "2 Hours",
                      style: TextStyle(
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
          const SizedBox(height: 20),

          const Center(
            child: Text(
              "Field Type:",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
          ),
          const SizedBox(height: 10),
          Center(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border.all(color: Colors.black26, width: 0.5),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 4,
                  ),
                ],
                borderRadius: BorderRadius.circular(24),
              ),
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.people_outline, color: Colors.black54),
                  SizedBox(width: 8),
                  Text(
                    "5 vs 5",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.black,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),

          const PriceSwitcher(),
          const SizedBox(height: 20),

          Divider(color: Colors.grey[400]),
          const SizedBox(height: 20),

          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Column(
              children: [
                const Center(
                  child: Text(
                    "Play Times:",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Column(
                  children: List.generate(timeSlots.length, (index) {
                    final slot = timeSlots[index];
                    final bool isAvailable = slot["available"];
                    final borderColor = _getBorderColor(index, isAvailable);

                    return Container(
                      margin: const EdgeInsets.only(bottom: 10),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 14),
                      decoration: BoxDecoration(
                        color: _getSlotColor(isAvailable),
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(
                          color: borderColor,
                          width: 2,
                        ),
                      ),
                      child: Center(
                        child: Text(
                          slot["time"],
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: _getTextColor(isAvailable),
                          ),
                        ),
                      ),
                    );
                  }),
                ),
              ],
            ),
          ),
          const SizedBox(height: 40),

          ElevatedButton(
            onPressed: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (context) => const AddReservationScreen(),
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF07F26D),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              minimumSize: const Size(double.infinity, 56),
            ),
            child: const Text(
              "Add Reservation",
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.w600,
                fontSize: 16,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Color _getSlotColor(bool available) {
    return available ? const Color(0xffe4fcee) : const Color(0xfffce1e1);
  }

  Color _getTextColor(bool available) {
    return available ? const Color(0xff025939) : const Color(0xff590203);
  }

  Color _getBorderColor(int index, bool available) {
    if (!available) return const Color(0xffaa7071);

    const borderColors = [
      Color(0xff74ab95),
    ];

    return borderColors[index % borderColors.length];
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
          BoxShadow(color: Colors.black.withOpacity(0.12), blurRadius: 4),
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
                        fontWeight: FontWeight.w700,
                        fontSize: 28,
                        color: Colors.black,
                      ),
                    ),
                    const TextSpan(
                      text: "EGP",
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 22,
                        color: Colors.black,
                      ),
                    ),
                    const TextSpan(
                      text: " / hr",
                      style: TextStyle(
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
