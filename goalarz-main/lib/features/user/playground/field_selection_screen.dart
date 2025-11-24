import 'package:flutter/material.dart';
import 'package:goalarz/features/user/playground/play_time_screen.dart';
import 'package:goalarz/features/user/playground/widgets/custom_choose_field_card.dart';

class FieldSelectionScreen extends StatefulWidget {
  @override
  _FieldSelectionScreenState createState() => _FieldSelectionScreenState();
}

class _FieldSelectionScreenState extends State<FieldSelectionScreen> {
  int? selectedFieldIndex=0;

  final List<Map<String, dynamic>> fields = [
    {
      "name": "Field 1",
      "type": "5-a-side",
      "price": "300 LE / Hour",
      "image": "https://via.placeholder.com/400x200/228B22/FFFFFF?text=Field+1",
    },
    {
      "name": "Field 2",
      "type": "7-a-side",
      "price": "450 LE / Hour",
      "image": "https://via.placeholder.com/400x200/32CD32/FFFFFF?text=Field+2",
    },
    {
      "name": "Field 3",
      "type": "11-a-side",
      "price": "800 LE / Hour",
      "image": "https://via.placeholder.com/400x200/3CB371/FFFFFF?text=Field+3",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 50),
            child: Row(
              spacing: 4,
              children: [
                Flexible(
                  flex: 2,
                  child: Container(
                    height: 4,
                    decoration: BoxDecoration(
                      color: Color(0xff025939),
                      borderRadius: BorderRadius.circular(5),
                      border: Border.all(color: Color(0xff025939)),
                    ),
                  ),
                ),
                Flexible(
                  flex: 1,
                  child: Container(
                    height: 2.5,
                    decoration: BoxDecoration(
                      color: Colors.grey,
                      borderRadius: BorderRadius.circular(5),
                      border: Border.all(color: Colors.grey),
                    ),
                  ),
                ),
                Flexible(
                  flex: 1,
                  child: Container(
                    height: 2.5,
                    decoration: BoxDecoration(
                      color: Colors.grey,
                      borderRadius: BorderRadius.circular(5),
                      border: Border.all(color: Colors.grey),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20,vertical: 7),
            child: Text(
              "Choose your field:",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
          ),
          SizedBox(height: 30),

          Expanded(
            child: ListView.builder(
              padding: EdgeInsets.symmetric(horizontal: 20),
              itemCount: fields.length,
              itemBuilder: (context, index) {
                final isExpanded = selectedFieldIndex == index;

                return GestureDetector(
                  onTap: () {
                    setState(() {
                      selectedFieldIndex = isExpanded ? null : index;
                    });
                  },
                  child: AnimatedContainer(
                    duration: Duration(milliseconds: 300),
                    curve: Curves.easeInOut,
                    margin: EdgeInsets.only(bottom: 16),
                    child: isExpanded
                        ? _buildExpandedField(fields[index])
                        : _buildCollapsedField(fields[index]["name"]),
                  ),
                );
              },
            ),
          ),

          Padding(
            padding: EdgeInsets.all(20),
            child: ElevatedButton(
              onPressed: selectedFieldIndex == null
                  ? null
                  : () {
                      Navigator.push(context, MaterialPageRoute(builder: (context) => PlayTimeScreen(),));
                    },
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xff07F26D),
                disabledBackgroundColor: Color(0xff07F26D),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                padding: EdgeInsets.symmetric(vertical: 5),
                minimumSize: Size(double.infinity, 56),
              ),
              child: Text(
                "Next",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildExpandedField(Map<String, dynamic> field) {
    return Container(
      decoration: BoxDecoration(
        color: Color(0xff07F26D),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20,vertical: 8),
        child: Column(
          children: [
            Text(
              field["name"],
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            // Divider(height: 2,),
            ClipRRect(
              borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
              child: CustomChooseFieldCard(imgPath: "assets/images/field1.png", price: "420", side: "7-a-side")
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCollapsedField(String name) {
    return Column(
      children: [
        Divider(color: Colors.grey[300], thickness: 1),
        SizedBox(height: 8),
        Text(name, style: TextStyle(fontSize: 16, color: Colors.grey[700])),
      ],
    );
  }
}
