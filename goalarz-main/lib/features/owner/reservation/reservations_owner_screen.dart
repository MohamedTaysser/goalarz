import 'package:flutter/material.dart';
import 'package:goalarz/features/owner/reservation/add_reservation_screen.dart';
import 'package:goalarz/features/owner/reservation/view_details_resrvation.dart';

class ReservationsOwnerScreen extends StatefulWidget {
  const ReservationsOwnerScreen({super.key});

  @override
  State<ReservationsOwnerScreen> createState() =>
      _ReservationsOwnerScreenState();
}

class _ReservationsOwnerScreenState extends State<ReservationsOwnerScreen> {
  String selectedStatus = "Active";
  DateTime? selectedDate;

  final List<Map<String, dynamic>> reservations = [
    {"name": "ElZoz1281", "date": "Monday - 25 September 2025", "online": true},
    {
      "name": "ElZoz1281",
      "date": "Monday - 25 September 2025",
      "online": false,
    },
    {"name": "ElZoz1281", "date": "Monday - 25 September 2025", "online": true},
    {
      "name": "ElZoz1281",
      "date": "Monday - 25 September 2025",
      "online": false,
    },
  ];

  Future<void> _pickDate() async {
    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime(2025, 9, 25),
      firstDate: DateTime(2020),
      lastDate: DateTime(2030),
    );
    if (picked != null) {
      setState(() => selectedDate = picked);
    }
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(13.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.all(6.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "Reservations status:  ",
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 16,
                      color: Colors.black,
                    ),
                  ),
                  Container(
                    width: 146,
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      border: Border.all(
                        color: const Color.fromRGBO(18, 18, 18, 0.25),
                        width: 0.5,
                      ),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: DropdownButtonHideUnderline(
                      child: DropdownButton<String>(
                        value: selectedStatus,
                        items: const [
                          DropdownMenuItem(
                            value: "Active",
                            child: Text("Active"),
                          ),
                          DropdownMenuItem(
                            value: "Ongoing",
                            child: Text("Ongoing"),
                          ),
                          DropdownMenuItem(
                            value: "Cancelled",
                            child: Text("Cancelled"),
                          ),
                        ],
                        onChanged: (value) {
                          setState(() => selectedStatus = value!);
                        },
                        icon: const Icon(Icons.chevron_right),
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Colors.black,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 5),
              child: GestureDetector(
                onTap: _pickDate,
                child: Container(
                  width: double.infinity,
                  height: 56,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 16,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    border: Border.all(
                      color: const Color.fromRGBO(18, 18, 18, 0.25),
                      width: 0.5,
                    ),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        selectedDate == null
                            ? "Date"
                            : "${selectedDate!.day}-${selectedDate!.month}-${selectedDate!.year}",
                        style: TextStyle(
                          color: selectedDate == null
                              ? const Color.fromRGBO(18, 18, 18, 0.25)
                              : Colors.black,
                          fontSize: 16,
                        ),
                      ),
                      const Icon(Icons.chevron_right, color: Colors.black),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 30),
            const Center(
              child: Text(
                "Reservations",
                style: TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 18,
                  color: Colors.black,
                ),
              ),
            ),

            const SizedBox(height: 16),
            Container(
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Color.fromRGBO(3, 149, 66, 0.15),
                    Color.fromRGBO(7, 242, 109, 0.15),
                  ],
                ),
                borderRadius: BorderRadius.circular(16),
              ),
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  Center(
                    child: Container(
                      width: double.infinity,
                      height: 56,
                      decoration: BoxDecoration(
                        color: const Color(0xff07F26D),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: TextButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => AddReservationScreen(),
                            ),
                          );
                        },
                        child: const Text(
                          "Add Reservation",
                          style: TextStyle(
                            color: Colors.black,
                            fontWeight: FontWeight.w600,
                            fontSize: 16,
                          ),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 15),
                  GridView.builder(
                    itemCount: reservations.length,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      mainAxisExtent: 220,
                      crossAxisSpacing: 10,
                      mainAxisSpacing: 10,
                    ),
                    itemBuilder: (context, index) {
                      final item = reservations[index];
                      return _buildReservationCard(item);
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildReservationCard(Map<String, dynamic> item) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(
          color: const Color.fromRGBO(18, 18, 18, 0.25),
          width: 0.5,
        ),
        borderRadius: BorderRadius.circular(8),
        boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 4)],
      ),
      padding: const EdgeInsets.all(12),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          const Text(
            "Field 1",
            style: TextStyle(fontWeight: FontWeight.w600, fontSize: 20),
          ),
          Text(
            "Name: ${item['name']}",
            style: const TextStyle(
              color: Color.fromRGBO(18, 18, 18, 0.5),
              fontSize: 14,
            ),
          ),
          Column(
            children: [
              const Text(
                "Date:",
                style: TextStyle(
                  color: Color.fromRGBO(18, 18, 18, 0.5),
                  fontSize: 14,
                ),
              ),
              Text(
                item['date'],
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Color.fromRGBO(18, 18, 18, 0.5),
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.circle,
                color: item['online']
                    ? const Color(0xFF025939)
                    : Colors.grey[400],
                size: 10,
              ),
              const SizedBox(width: 5),
              Text(
                item['online'] ? "Online" : "Offline",
                style: TextStyle(
                  color: item['online'] ? const Color(0xFF025939) : Colors.grey,
                  fontSize: 14,
                ),
              ),
            ],
          ),
          const Divider(color: Colors.black26),
          TextButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ViewDetailsReservation(
                    name: item['name'],
                    fieldName: 'El Nasr Sporting club',
                    fieldNumber: 'Field 1',
                    fieldType: '5 vs 5',
                    date: item['date'],
                    hours: '7:00 PM - 9:00 PM',
                    location: '22 El Horreya Avenue, Smouha District, Alexandria, Egypt',
                    online: item['online'],
                  ),
                ),
              );
            },
            child: const Text(
              "View Details",
              style: TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 14,
                color: Colors.black,
              ),
            ),
          ),


        ],
      ),
    );
  }
}
