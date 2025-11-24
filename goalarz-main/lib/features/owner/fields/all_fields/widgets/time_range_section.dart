import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class TimeRangeSection extends StatelessWidget {
  final String title;
  final IconData icon;
  final TimeOfDay from;
  final TimeOfDay to;
  final VoidCallback onFromDec;
  final VoidCallback onFromInc;
  final VoidCallback onToDec;
  final VoidCallback onToInc;
  final VoidCallback onFromTap;
  final VoidCallback onToTap;

  const TimeRangeSection({
    super.key,
    required this.title,
    required this.icon,
    required this.from,
    required this.to,
    required this.onFromDec,
    required this.onFromInc,
    required this.onToDec,
    required this.onToInc,
    required this.onFromTap,
    required this.onToTap,
  });

  String _fmt(TimeOfDay t) {
    final now = DateTime.now();
    final dt = DateTime(now.year, now.month, now.day, t.hour, t.minute);
    return DateFormat("h:mm a").format(dt);
  }

  @override
  Widget build(BuildContext context) {
    const green = Color(0xFF0A6C33);

    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: Colors.black),
            const SizedBox(width: 10),
            Text(
              title,
              style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
            ),
          ],
        ),
        const SizedBox(height: 12),

        LayoutBuilder(
          builder: (context, constraints) {
            final boxWidth = (constraints.maxWidth - 40) / 2;
            return Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildTimeBox(
                  label: "From:",
                  width: boxWidth,
                  time: _fmt(from),
                  onDec: onFromDec,
                  onInc: onFromInc,
                  onTap: onFromTap,
                ),
                _buildTimeBox(
                  label: "To:",
                  width: boxWidth,
                  time: _fmt(to),
                  onDec: onToDec,
                  onInc: onToInc,
                  onTap: onToTap,
                ),
              ],
            );
          },
        ),
      ],
    );
  }

  Widget _buildTimeBox({
    required String label,
    required double width,
    required String time,
    required VoidCallback onDec,
    required VoidCallback onInc,
    required VoidCallback onTap,
  }) {
    const green = Color(0xFF0A6C33);
    return SizedBox(
      width: width,
      child: Row(
        children: [
          Text(
            label,
            style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
          ),
          const SizedBox(width: 5),
          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border.all(color: Colors.black.withOpacity(0.2)),
                borderRadius: BorderRadius.circular(10),
              ),
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    GestureDetector(
                      onTap: onDec,
                      child: const Icon(
                        Icons.arrow_left,
                        color: green,
                        size: 24,
                      ),
                    ),
                    const SizedBox(width: 3),
                    GestureDetector(
                      onTap: onTap,
                      child: _TimeText(value: time),
                    ),
                    const SizedBox(width: 3),
                    GestureDetector(
                      onTap: onInc,
                      child: const Icon(
                        Icons.arrow_right,
                        color: green,
                        size: 24,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _TimeText extends StatelessWidget {
  final String value;
  const _TimeText({required this.value});

  @override
  Widget build(BuildContext context) {
    final parts = value.split(" ");
    final main = parts[0];
    final period = parts.length > 1 ? parts[1] : "";

    return RichText(
      text: TextSpan(
        style: const TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 18,
          color: Colors.black,
        ),
        children: [
          TextSpan(text: "$main "),
          TextSpan(
            text: period,
            style: TextStyle(
              color: period == "AM"
                  ? Colors.blue.shade800
                  : Colors.green.shade800,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
