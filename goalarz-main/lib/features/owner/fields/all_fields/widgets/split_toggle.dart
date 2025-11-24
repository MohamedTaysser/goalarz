import 'package:flutter/material.dart';

class SplitToggle extends StatelessWidget {
  final bool isSplit;
  final ValueChanged<bool> onChanged;

  const SplitToggle({
    super.key,
    required this.isSplit,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    const green = Color(0xFF0A6C33);

    return Column(
      children: [
        // Split
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              "Split",
              style: TextStyle(fontWeight: FontWeight.w600, fontSize: 17),
            ),
            GestureDetector(
              onTap: () => onChanged(true),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                width: 50,
                height: 22,
                decoration: BoxDecoration(
                  color: isSplit ? green : Colors.transparent,
                  border: Border.all(
                    color: isSplit ? green : Colors.grey,
                    width: 1.2,
                  ),
                  borderRadius: BorderRadius.circular(20),
                ),
                alignment: isSplit
                    ? Alignment.centerRight
                    : Alignment.centerLeft,
                padding: const EdgeInsets.symmetric(horizontal: 3),
                child: Container(
                  width: 18,
                  height: 18,
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.sports_soccer,
                    color: green,
                    size: 12,
                  ),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),

        // No Split
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              "No Split",
              style: TextStyle(fontWeight: FontWeight.w600, fontSize: 17),
            ),
            GestureDetector(
              onTap: () => onChanged(false),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                width: 50,
                height: 22,
                decoration: BoxDecoration(
                  color: isSplit ? Colors.transparent : green,
                  border: Border.all(
                    color: isSplit ? Colors.grey : green,
                    width: 1.2,
                  ),
                  borderRadius: BorderRadius.circular(20),
                ),
                alignment: isSplit
                    ? Alignment.centerLeft
                    : Alignment.centerRight,
                padding: const EdgeInsets.symmetric(horizontal: 3),
                child: Container(
                  width: 18,
                  height: 18,
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.sports_soccer,
                    color: green,
                    size: 12,
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
