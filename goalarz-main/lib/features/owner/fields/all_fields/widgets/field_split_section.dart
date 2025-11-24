import 'package:flutter/material.dart';

class FieldSplitSection extends StatelessWidget {
  final bool isSplit;
  const FieldSplitSection({super.key, required this.isSplit});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: Image.asset(
              isSplit ? "assets/images/foot1.png" : "assets/images/foot2.jpg",
              height: 200,
              width: 250,
              fit: BoxFit.fitWidth,
            ),
          ),
          const SizedBox(height: 8),
          if (isSplit)
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: const [
                Text("5-a-Side", style: TextStyle(fontWeight: FontWeight.w500)),
                Text("5-a-Side", style: TextStyle(fontWeight: FontWeight.w500)),
              ],
            ),
        ],
      ),
    );
  }
}
