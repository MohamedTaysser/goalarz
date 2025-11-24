import 'package:flutter/material.dart';

import 'custom_card.dart';
import 'field_details_screen.dart';


class MyFieldsScreen extends StatefulWidget {
  const MyFieldsScreen({super.key});

  @override
  State<MyFieldsScreen> createState() => _MyFieldsScreenState();
}

class _MyFieldsScreenState extends State<MyFieldsScreen> {
  final List<Map<String, String>> cardList = [
    {
      "title": "Field 1",
      "facility": "El Nasr Sporting Club",
      'path': "assets/images/field1.png",
    },
    {
      "title": "Field 2",
      "facility": "Smouha Club",
      'path': "assets/images/field1.png",
    },
    {
      "title": "Field 3",
      "facility": "El Ahly Sporting Club",
      'path': "assets/images/field1.png",
    },
    {
      "title": "Field 4",
      "facility": "Alex Stadium",
      'path': "assets/images/field1.png",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 3),
            const Text(
              "The fields you are assigned to:",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 30),
            Expanded(
              child: ListView.separated(
                physics: const BouncingScrollPhysics(),
                itemCount: cardList.length,
                separatorBuilder: (context, index) =>
                    const SizedBox(height: 17),
                itemBuilder: (context, index) {
                  final field = cardList[index];
                  return CustomCardOwner(
                    title: field["title"]!,
                    facility: field["facility"]!,
                    path: field["path"]!, page: BookPlaygroundScreen(),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

