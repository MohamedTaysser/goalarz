import 'package:flutter/material.dart';
import 'price_row.dart';

class DayPricesSection extends StatelessWidget {
  final TextEditingController dayMorning;
  final TextEditingController dayEvening;

  const DayPricesSection({
    super.key,
    required this.dayMorning,
    required this.dayEvening,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Row(
          children: [
            Icon(Icons.price_change_outlined, color: Colors.black),
            SizedBox(width: 8),
            Text(
              "Day Times Prices:",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 23),
            ),
          ],
        ),
        const SizedBox(height: 16),

        const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.wb_sunny_outlined, color: Colors.black),
            SizedBox(width: 10),
            Text(
              "Morning - Afternoon",
              style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
            ),
          ],
        ),
        const SizedBox(height: 15),
        PriceRow(label: "Price:", controller: dayMorning, step: 20),

        const SizedBox(height: 25),
        Divider(color: Colors.grey),
        const SizedBox(height: 10),

        const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.nightlight_round, color: Colors.black),
            SizedBox(width: 10),
            Text(
              "Evening - Night",
              style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
            ),
          ],
        ),
        const SizedBox(height: 15),
        PriceRow(label: "Price:", controller: dayEvening, step: 20),
      ],
    );
  }
}
