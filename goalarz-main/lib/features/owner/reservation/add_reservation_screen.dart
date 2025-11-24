import 'package:flutter/material.dart';
import '../fields/field_details_screen.dart';
import 'choose_half_screen.dart';

class AddReservationScreen extends StatefulWidget {
  const AddReservationScreen({super.key});

  @override
  State<AddReservationScreen> createState() => _AddReservationScreenState();
}

class _AddReservationScreenState extends State<AddReservationScreen> {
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
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 15),
              InkWell(
                onTap: () {
                  showDatePicker(
                    context: context,
                    initialDate: DateTime.now(),
                    firstDate: DateTime.now(),
                    lastDate: DateTime.now().add(const Duration(days: 30)),
                  );
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 14,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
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
                      const Icon(
                        Icons.keyboard_arrow_right,
                        color: Colors.grey,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 4,
                    ),
                  ],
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
                        final isSelected = selectedTimeIndex == index;
                        final isAvailable = slot["available"];

                        return Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Expanded(
                              child: GestureDetector(
                                onTap: isAvailable
                                    ? () {
                                        setState(() {
                                          selectedTimeIndex = index;
                                        });
                                      }
                                    : null,
                                child: Container(
                                  margin: const EdgeInsets.only(
                                    bottom: 12,
                                    right: 10,
                                  ),
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 16,
                                    vertical: 14,
                                  ),
                                  decoration: BoxDecoration(
                                    color: _getSlotColor(
                                      isAvailable,
                                      isSelected,
                                    ),
                                    borderRadius: BorderRadius.circular(8),
                                    border: isSelected
                                        ? Border.all(
                                            color: Colors.green,
                                            width: 2,
                                          )
                                        : null,
                                  ),
                                  child: Center(
                                    child: Text(
                                      slot["time"],
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w500,
                                        color: _getTextColor(
                                          isAvailable,
                                          isSelected,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),

                            GestureDetector(
                              onTap: isAvailable
                                  ? () {
                                      setState(() {
                                        selectedTimeIndex = index;
                                      });
                                    }
                                  : null,
                              child: Icon(
                                isAvailable
                                    ? (isSelected
                                          ? Icons.check_circle
                                          : Icons.radio_button_unchecked)
                                    : Icons.close,
                                color: isAvailable
                                    ? Colors.green
                                    : Colors.red[300],
                                size: 26,
                              ),
                            ),
                          ],
                        );
                      }),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 80),
            ],
          ),
        ),
      ),

      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ElevatedButton(
              onPressed: selectedTimeIndex == null
                  ? null
                  : () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ChooseHalfScreen(),
                        ),
                      );
                    },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xff07F26D),
                disabledBackgroundColor: const Color(0xffBDBDBD),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                minimumSize: const Size(double.infinity, 56),
              ),
              child: const Text(
                "Add",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
            ),
            const SizedBox(height: 12),
            OutlinedButton(
              onPressed: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => BookPlaygroundScreen(),)),
              style: OutlinedButton.styleFrom(
                side: BorderSide(color: Colors.grey[300]!),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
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
    );
  }

  Color _getSlotColor(bool available, bool selected) {
    if (!available) return Color(0xfffce1e1);
    if (selected) return Color(0xffe4fcee);
    return Color(0xffe4fcee);
  }

  Color _getTextColor(bool available, bool selected) {
    if (!available) return Color(0xff590203);
    if (selected) return Color(0xff025939);
    return Color(0xff025939);
  }
}
