import 'package:flutter/material.dart';

class CustomRecentlyCard extends StatelessWidget {
  const CustomRecentlyCard({super.key, required this.imgPath, required this.title, required this.day, required this.children, required this.color});
final String imgPath;
final String title;
final String day;
final List<Widget> children;
final Color color;
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.maxFinite,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.white24),
      ),
      child: Column(
        children: [
          ClipRRect(
            borderRadius: BorderRadiusGeometry.circular(10),
            child: Image(
              image: AssetImage(imgPath,),
              height: 170,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20,vertical: 12),
            child: Column(
              spacing: 5,
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,style: TextStyle(fontSize: 18,fontWeight: FontWeight.w900),),
                Row(
                  children: [
                    Icon(Icons.watch_later_outlined),
                    Text(day)
                  ],
                ),
                Column(
                  children: children,
                ),

              ],
            ),
          )
        ],
      ),
    );
  }
}
