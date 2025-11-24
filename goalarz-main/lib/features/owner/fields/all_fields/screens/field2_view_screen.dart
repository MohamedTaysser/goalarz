import 'package:flutter/material.dart';
import '../widgets/time_range_section.dart';
import '../widgets/field_split_section.dart';
import '../widgets/split_toggle.dart';
import '../widgets/price_row.dart';
import '../widgets/day_prices_section.dart';
import '../widgets/renting_section.dart';
import '../widgets/action_buttons.dart';
import '../controllers/field_controller.dart';

class Field2ViewScreen extends StatefulWidget {
  const Field2ViewScreen({super.key});

  @override
  State<Field2ViewScreen> createState() => _Field2ViewScreenState();
}

class _Field2ViewScreenState extends State<Field2ViewScreen> {
  late final FieldController c;

  @override
  void initState() {
    super.initState();
    c = FieldController()
      ..morning5v5Price.text = "300"
      ..evening5v5Price.text = "300"
      ..dayMorningPrice.text = "500"
      ..dayEveningPrice.text = "500";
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
                    "assets/images/field2.png",
                    height: 160,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),

                const SizedBox(height: 25),

                // Morning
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

                const SizedBox(height: 12),
                divider,
                const SizedBox(height: 12),

                // Evening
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

                const SizedBox(height: 25),
                divider,
                const SizedBox(height: 10),

                // Field Split (image + labels when split)
                const Text(
                  "Field Split",
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 10),
                FieldSplitSection(isSplit: c.isSplit),
                const SizedBox(height: 25),

                // 5 vs 5 prices (these are the split prices)
                const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.wb_sunny_outlined, color: Colors.black),
                    SizedBox(width: 10),
                    Text(
                      "Morning - Afternoon",
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 15,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 15),
                PriceRow(
                  label: "Price:",
                  controller: c.morning5v5Price,
                  step: 20,
                ),

                const SizedBox(height: 25),
                const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.nightlight_round, color: Colors.black),
                    SizedBox(width: 10),
                    Text(
                      "Evening - Night",
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 15,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 15),
                PriceRow(
                  label: "Price:",
                  controller: c.evening5v5Price,
                  step: 20,
                ),

                const SizedBox(height: 25),

                // Split / No Split toggle
                SplitToggle(
                  isSplit: c.isSplit,
                  onChanged: (v) => c.setSplit(v),
                ),

                const SizedBox(height: 15),
                Divider(color: Colors.grey[200]!),
                const SizedBox(height: 20),

                // Day Prices (whole field) +/-20
                DayPricesSection(
                  dayMorning: c.dayMorningPrice,
                  dayEvening: c.dayEveningPrice,
                ),

                const SizedBox(height: 25),
                const Divider(thickness: 0.7),
                const SizedBox(height: 15),

                // Renting (min hours +/-30 mins, football +/-10)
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
