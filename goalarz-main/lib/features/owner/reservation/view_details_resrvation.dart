import 'package:flutter/material.dart';

class ViewDetailsReservation extends StatelessWidget {
  final String name;
  final String fieldName;
  final String fieldNumber;
  final String fieldType;
  final String date;
  final String hours;
  final String location;
  final bool online;

  const ViewDetailsReservation({
    super.key,
    required this.name,
    required this.fieldName,
    required this.fieldNumber,
    required this.fieldType,
    required this.date,
    required this.hours,
    required this.location,
    required this.online,
  });

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: const Color(0xFFFAFAFA),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text.rich(
                  TextSpan(
                    text: "Name: ",
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 16,
                      color: Colors.black,
                    ),
                    children: [
                      TextSpan(
                        text: name,
                        style: const TextStyle(
                          fontWeight: FontWeight.w400,
                          color: Colors.black,
                        ),
                      ),
                    ],
                  ),
                ),
                const Text.rich(
                  TextSpan(
                    text: "Mobile: ",
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 16,
                      color: Colors.black,
                    ),
                    children: [
                      TextSpan(
                        text: "01255889977",
                        style: TextStyle(
                          fontWeight: FontWeight.w400,
                          color: Colors.black,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            SizedBox(height: screenWidth * 0.04),
            Center(
              child: SizedBox(
                width: screenWidth * 0.5,
                child: Divider(color: Colors.grey[400]),
              ),
            ),
            SizedBox(height: screenWidth * 0.05),

            Text.rich(
              TextSpan(
                text: "Facility:  ",
                style: const TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 16,
                  color: Colors.black,
                ),
                children: [
                  TextSpan(
                    text: "$fieldName ",
                    style: const TextStyle(fontWeight: FontWeight.w400),
                  ),
                  TextSpan(
                    text: "($fieldNumber)",
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                ],
              ),
            ),
            SizedBox(height: screenWidth * 0.03),

            Container(
              width: double.infinity,
              height: screenWidth * 0.5,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                image: const DecorationImage(
                  image: AssetImage("assets/images/elnasr.png"),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            SizedBox(height: screenWidth * 0.05),

            /// 📋 Field Type
            _buildInfoRow("Field Type:", fieldType),
            _buildInfoRow("Date:", date),
            _buildInfoRow("Hours:", hours),
            _buildInfoRow("Location:", location, isMultiline: true),

            SizedBox(height: screenWidth * 0.05),

            Row(
              children: [
                const Text(
                  "Reservation status: ",
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 16,
                    color: Colors.black,
                  ),
                ),
                Icon(
                  Icons.circle,
                  size: 12,
                  color: online ? const Color(0xFF07F26D) : Colors.grey,
                ),
                const SizedBox(width: 5),
                Text(
                  online ? "Online" : "Offline",
                  style: TextStyle(
                    fontWeight: FontWeight.w400,
                    fontSize: 16,
                    color:
                    online ? const Color(0xFF07F26D) : Colors.grey[600],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(String title, String value,
      {bool isMultiline = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment:
        isMultiline ? CrossAxisAlignment.start : CrossAxisAlignment.center,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontWeight: FontWeight.w700,
              fontSize: 16,
            ),
          ),
          const SizedBox(width: 6),
          Flexible(
            child: Text(
              value,
              style: const TextStyle(
                fontWeight: FontWeight.w400,
                fontSize: 16,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
