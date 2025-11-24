import 'package:flutter/material.dart';
import 'package:goalarz/features/user/playground/choose_your_half_screen.dart';

class PlayTimeScreen extends StatefulWidget {
  @override
  _PlayTimeScreenState createState() => _PlayTimeScreenState();
}

class _PlayTimeScreenState extends State<PlayTimeScreen> {
  int? selectedTimeIndex;

  final List<Map<String, dynamic>> timeSlots = [
    {"time": "10:00 AM - 12:00 PM", "available": true},
    {"time": "12:00 PM - 2:00 PM", "available": true},
    {"time": "2:00 PM - 4:00 PM", "available": false},
    {"time": "4:00 PM - 6:00 PM", "available": false},
    {"time": "6:00 PM - 8:00 PM", "available": true},
    {"time": "8:00 PM - 10:00 PM", "available": false},
  ];

  @override
  void initState() {
    super.initState();
    for (int i = 0; i < timeSlots.length; i++) {
      if (timeSlots[i]["available"] == true) {
        selectedTimeIndex = i;
        break;
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Choose Play Times",
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black),
        ),
        centerTitle: true,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 50),
            child: Row(
              spacing: 4,
              children: [
                Flexible(
                  flex: 1,
                  child: Container(
                    height: 2.5,
                    decoration: BoxDecoration(
                      color: Colors.grey,
                      borderRadius: BorderRadius.circular(5),
                      border: Border.all(color: Colors.grey),
                    ),
                  ),
                ),
                Flexible(
                  flex: 2,
                  child: Container(
                    height: 4,
                    decoration: BoxDecoration(
                      color: const Color(0xff025939),
                      borderRadius: BorderRadius.circular(5),
                      border: Border.all(color: const Color(0xff025939)),
                    ),
                  ),
                ),
                Flexible(
                  flex: 1,
                  child: Container(
                    height: 2.5,
                    decoration: BoxDecoration(
                      color: Colors.grey,
                      borderRadius: BorderRadius.circular(5),
                      border: Border.all(color: Colors.grey),
                    ),
                  ),
                ),
              ],
            ),
          ),

          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
            child: Text(
              "Choose a timing:",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: InkWell(
              onTap: () {
                showDatePicker(
                  context: context,
                  initialDate: DateTime.now(),
                  firstDate: DateTime.now(),
                  lastDate: DateTime.now().add(const Duration(days: 30)),
                );
              },
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey[300]!),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Date",
                      style: TextStyle(fontSize: 16, color: Colors.grey[600]),
                    ),
                    const Icon(Icons.keyboard_arrow_right, color: Colors.grey),
                  ],
                ),
              ),
            ),
          ),

          const SizedBox(height: 30),

          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: Text(
              "Play Times:",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
          ),

          const SizedBox(height: 12),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              itemCount: timeSlots.length,
              itemBuilder: (context, index) {
                final slot = timeSlots[index];
                final isSelected = selectedTimeIndex == index;
                final isAvailable = slot["available"];

                return GestureDetector(
                  onTap: isAvailable
                      ? () {
                    setState(() {
                      selectedTimeIndex = index;
                    });
                  }
                      : null,
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                    decoration: BoxDecoration(
                      color: _getSlotColor(isAvailable, isSelected),
                      borderRadius: BorderRadius.circular(8),
                      border: isSelected
                          ? Border.all(color: Colors.green, width: 2)
                          : null,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          slot["time"],
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            color: _getTextColor(isAvailable, isSelected),
                          ),
                        ),
                        if (isAvailable)
                          Icon(
                            isSelected ? Icons.check_circle : Icons.radio_button_unchecked,
                            color: isSelected ? Colors.green : Colors.green[300],
                            size: 24,
                          )
                        else
                          Icon(
                            Icons.close,
                            color: Colors.red[300],
                            size: 24,
                          ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                ElevatedButton(
                  onPressed: selectedTimeIndex == null
                      ? null
                      : () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ChooseYourHalfScreen(),
                      ),
                    );

                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xff07F26D),
                    disabledBackgroundColor: const Color(0xffBDBDBD),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 5),
                    minimumSize: const Size(double.infinity, 56),
                  ),
                  child: const Text(
                    "Next",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                OutlinedButton(
                  onPressed: () => Navigator.pop(context),
                  style: OutlinedButton.styleFrom(
                    side: BorderSide(color: Colors.grey[300]!),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 18),
                    minimumSize: const Size(double.infinity, 56),
                  ),
                  child: Text(
                    "Back",
                    style: TextStyle(fontSize: 18, color: Colors.grey[700]),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Color _getSlotColor(bool available, bool selected) {
    if (!available) return Colors.red[50]!;
    if (selected) return Colors.green[100]!;
    return Colors.green[50]!;
  }

  Color _getTextColor(bool available, bool selected) {
    if (!available) return Colors.red[400]!;
    if (selected) return Colors.green[800]!;
    return Colors.black87;
  }
}
