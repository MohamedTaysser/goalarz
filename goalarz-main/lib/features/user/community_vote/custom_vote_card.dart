import 'package:flutter/material.dart';

class CustomVoteCard extends StatelessWidget {
  const CustomVoteCard({
    super.key,
    required this.title,
    required this.type,
    required this.number,
    required this.iconData1,
    required this.iconData2,
    required this.index,
    required this.selectedIndex,
    required this.onChanged,
  });

  final String title;
  final String type;
  final String number;
  final IconData iconData1;
  final IconData iconData2;
  final int index;
  final int? selectedIndex;
  final Function(int) onChanged;

  @override
  Widget build(BuildContext context) {
    final isSelected = selectedIndex == index;

    // ألوان حسب النوع
    final cardColor = type == 'Public' ? Color(0xff157b34) : Color(0xff98810b);
    final borderColor = type == 'Public' ? Color(0xff157b34) : Color(0xff98810b);
    final radioColor = type == 'Public' ? Colors.green : Colors.yellow[700];

    return GestureDetector(
      onTap: () => onChanged(index),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            width: MediaQuery.of(context).size.width*.75,
            margin: EdgeInsets.symmetric(vertical: 12),
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: cardColor,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: borderColor, width: 1.5),
              boxShadow: [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 4,
                  offset: Offset(0, 2),
                ),
              ],
              image: DecorationImage(
                image: AssetImage("assets/images/football.png"),
                fit: BoxFit.none,
                opacity: 0.1,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: 10),
                Row(
                  children: [
                    Icon(iconData1, color: Colors.white),
                    SizedBox(width: 8),
                    Text(type, style: TextStyle(fontSize: 16, color: Colors.white)),
                  ],
                ),
                SizedBox(height: 5),
                Row(
                  children: [
                    Icon(iconData2, color: Colors.white),
                    SizedBox(width: 8),
                    Text("$number players", style: TextStyle(fontSize: 16, color: Colors.white)),
                  ],
                ),
              ],
            ),
          ),
          Positioned(
            right: -10,
            top: 55,
            child: Radio<int>(
              value: index,
              groupValue: selectedIndex,
              activeColor: radioColor,
              onChanged: (value) {
                if (value != null) onChanged(value);
              },
            ),
          ),
        ],
      ),
    );
  }
}
