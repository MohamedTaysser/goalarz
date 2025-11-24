import 'package:flutter/material.dart';
import 'all_fields/screens/field1_view_screen.dart';
import 'all_fields/screens/field2_view_screen.dart';
import 'all_fields/screens/field3_view_screen.dart';
import 'custom_card.dart';

class EditFields extends StatefulWidget {
  const EditFields({super.key});

  @override
  State<EditFields> createState() => _EditFieldsState();
}

class _EditFieldsState extends State<EditFields> {
  final List<Map<String, dynamic>> cardList = [
    {
      "title": "Field 1",
      "facility": "El Nasr Sporting Club",
      'path': "assets/images/field1.png",
      'page': const Field1ViewScreen(),
    },
    {
      "title": "Field 2",
      "facility": "Smouha Club",
      'path': "assets/images/field2.png",
      'page': const Field2ViewScreen(),
    },
    {
      "title": "Field 3",
      "facility": "El Ahly Sporting Club",
      'path': "assets/images/field3.png",
      'page': const Field3ViewScreen(),
    },
  ];

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 15),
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
                    path: field["path"]!,
                    page: field["page"], // ✅ كل فيلد له صفحة مستقلة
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
