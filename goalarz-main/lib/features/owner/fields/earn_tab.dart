import 'package:flutter/material.dart';

class EarnTab extends StatefulWidget {
   EarnTab({super.key});

  @override
  State<EarnTab> createState() => _EarnTabState();
}

class _EarnTabState extends State<EarnTab> {
  bool isClaimed = true;

  @override
  Widget build(BuildContext context)  {
    final title = isClaimed ? "Claimed" : "Ongoing";
    final mainColor =
    isClaimed ? const Color(0xFF025939) : const Color(0xFF590203);
    final bgColor = isClaimed
        ? const Color(0xFF07F26D).withOpacity(0.15)
        : const Color(0xFFE4070B).withOpacity(0.15);

    final data = isClaimed
        ? [
      {"time": "2:00 PM - 4:00 PM", "amount": "720 EGP"},
      {"time": "4:00 PM - 6:00 PM", "amount": "870 EGP"},
    ]
        : [
      {"time": "8:00 PM - 10:00 PM", "amount": "420 EGP"},
      {"time": "10:00 PM - 12:00 AM", "amount": "580 EGP"},
    ];

    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 10),
          const Center(
            child: Text(
              "This data represent the earnings gained during the\nMonth.",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 14, color: Colors.black87),
            ),
          ),
          const SizedBox(height: 20),
          InkWell(
            onTap: () {
              showDatePicker(
                context: context,
                initialDate: DateTime.now(),
                firstDate: DateTime(2024),
                lastDate: DateTime(2026),
              );
            },
            child: Container(
              padding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey[300]!),
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("Date",
                      style: TextStyle(fontSize: 16, color: Colors.grey)),
                  Icon(Icons.arrow_forward_ios,
                      size: 18, color: Colors.grey),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
              // boxShadow: [
              //   BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 6),
              // ],
            ),
            child: Column(
              children: [
                // 🔹 العنوان مع الأسهم
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.arrow_left,
                          color: Colors.black54, size: 28),
                      onPressed: () => setState(() => isClaimed = true),
                    ),
                    Text(title,
                        style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: Colors.black)),
                    IconButton(
                      icon: const Icon(Icons.arrow_right,
                          color: Colors.black54, size: 28),
                      onPressed: () => setState(() => isClaimed = false),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                Column(
                  children: data
                      .map((e) => _earningItem(
                      e['time']!, e['amount']!, bgColor, mainColor))
                      .toList(),
                ),
                const SizedBox(height: 20),
                const Divider(thickness: 0.8, color: Colors.grey),
                const SizedBox(height: 12),
                if (isClaimed) ...[
                  const Text("Total Earnings",
                      style:
                      TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
                  const SizedBox(height: 10),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 18),
                    decoration: BoxDecoration(
                      color: bgColor,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Center(
                      child: Text(
                        _calculateTotal(data),
                        style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: mainColor),
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _earningItem(
      String time, String amount, Color bgColor, Color textColor) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(time,
              style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: textColor)),
          Text(amount,
              style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: textColor)),
        ],
      ),
    );
  }

  String _calculateTotal(List<Map<String, dynamic>> data) {
    double total = 0;
    for (var e in data) {
      total += double.tryParse(e['amount']!.split(" ").first) ?? 0;
    }
    return "${total.toInt()} EGP";
  }
}
