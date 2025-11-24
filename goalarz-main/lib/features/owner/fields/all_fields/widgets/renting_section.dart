import 'package:flutter/material.dart';
import 'price_row.dart';

class RentingSection extends StatelessWidget {
  final TextEditingController minHoursController;
  final TextEditingController footballRentController;

  const RentingSection({
    super.key,
    required this.minHoursController,
    required this.footballRentController,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Row(
          children: [
            Icon(Icons.timer_outlined, color: Colors.black),
            SizedBox(width: 8),
            Text(
              "Minimum Hours Plan:",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 23),
            ),
          ],
        ),
        const SizedBox(height: 14),
        PriceRow(
          label: "",
          controller: minHoursController,
          unit: "Hrs",
          step: 30,
        ),

        const SizedBox(height: 25),
        Divider(color: Colors.grey[300]),
        const SizedBox(height: 15),

        const Row(
          children: [
            Icon(Icons.sports_soccer, color: Colors.black),
            SizedBox(width: 8),
            Text(
              "Foot Ball Renting",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 23),
            ),
          ],
        ),
        const SizedBox(height: 14),
        PriceRow(
          label: "",
          controller: footballRentController,
          unit: "EGP/hr",
          step: 10,
        ),
      ],
    );
  }
}
