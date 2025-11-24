import 'package:flutter/material.dart';
import '../widgets/time_range_section.dart';
import '../widgets/day_prices_section.dart';
import '../widgets/renting_section.dart';
import '../widgets/action_buttons.dart';
import '../controllers/field_controller.dart';

class Field1ViewScreen extends StatefulWidget {
  const Field1ViewScreen({super.key});

  @override
  State<Field1ViewScreen> createState() => _Field1ViewScreenState();
}

class _Field1ViewScreenState extends State<Field1ViewScreen> {
  late final FieldController c;

  @override
  void initState() {
    super.initState();
    c = FieldController();
  }

  @override
  void dispose() {
    c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const divider = Divider(thickness: 0.7);
    return AnimatedBuilder(
      animation: c,
      builder: (context, _) {
        return Scaffold(
          backgroundColor: Colors.white,
          appBar: AppBar(
            leading: IconButton(
              icon: const Icon(Icons.arrow_back_ios_new, color: Colors.black),
              onPressed: () => Navigator.pop(context),
            ),
            elevation: 0,
            backgroundColor: Colors.white,
          ),
          body: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Field View
                Row(
                  children: const [
                    Icon(Icons.image_outlined, color: Colors.black, size: 28),
                    SizedBox(width: 8),
                    Text(
                      "Field View",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                ClipRRect(
                  borderRadius: BorderRadius.circular(6),
                  child: Image.asset(
                    "assets/images/field1.png",
                    height: 160,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),

                const SizedBox(height: 25),

                // Morning - Afternoon
                TimeRangeSection(
                  title: "Morning - Afternoon",
                  icon: Icons.wb_sunny_outlined,
                  from: c.morningStart,
                  to: c.morningEnd,
                  onFromDec: c.decMorningStart,
                  onFromInc: c.incMorningStart,
                  onToDec: c.decMorningEnd,
                  onToInc: c.incMorningEnd,
                  onFromTap: () =>
                      c.pickTime(context, morning: true, start: true),
                  onToTap: () =>
                      c.pickTime(context, morning: true, start: false),
                ),

                const SizedBox(height: 10),
                divider,
                const SizedBox(height: 10),

                // Evening - Night
                TimeRangeSection(
                  title: "Evening - Night",
                  icon: Icons.nightlight_round,
                  from: c.eveningStart,
                  to: c.eveningEnd,
                  onFromDec: c.decEveningStart,
                  onFromInc: c.incEveningStart,
                  onToDec: c.decEveningEnd,
                  onToInc: c.incEveningEnd,
                  onFromTap: () =>
                      c.pickTime(context, morning: false, start: true),
                  onToTap: () =>
                      c.pickTime(context, morning: false, start: false),
                ),

                const Divider(thickness: 0.7, height: 40),
                DayPricesSection(
                  dayMorning: c.dayMorningPrice,
                  dayEvening: c.dayEveningPrice,
                ),

                const SizedBox(height: 10),
                divider,
                const SizedBox(height: 10),

                // Renting: min hours (+/- 30 mins), football (+/- 10)
                RentingSection(
                  minHoursController: c.minHoursController,
                  footballRentController: c.footballRent,
                ),

                const SizedBox(height: 30),
                const ActionButtons(),
              ],
            ),
          ),
        );
      },
    );
  }
}
