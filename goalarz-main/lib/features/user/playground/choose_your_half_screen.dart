import 'package:flutter/material.dart';
import 'package:goalarz/features/user/playground/playground_available_screen.dart';
import 'package:goalarz/features/user/playground/reservation_details_screen.dart';
import 'package:goalarz/features/user/playground/success_reseved_screen.dart';

class ChooseYourHalfScreen extends StatefulWidget {
  const ChooseYourHalfScreen({super.key});

  @override
  State<ChooseYourHalfScreen> createState() => _ChooseYourHalfScreenState();
}

class _ChooseYourHalfScreenState extends State<ChooseYourHalfScreen> {
  int? selectedHalfIndex=0;
  final List<String> halves = ["First Half", "Second Half"];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          "Choose Play Times",
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Progress bar
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 20),
              child: Row(
                children: [
                  Flexible(flex: 1, child: Container(height: 2.5, color: Colors.grey)),
                  SizedBox(width: 4),
                  Flexible(flex: 1, child: Container(height: 2.5, color: Colors.grey)),
                  SizedBox(width: 4),
                  Flexible(flex: 2, child: Container(height: 4, color: Color(0xff025939))),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Choose a half:",
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 10),
                  Text(
                    "For fields that are wider than 5 vs 5, you can still reserve half of the perimeter and pay the fee of a regular 5 vs 5 field in case the actual one is occupied atm",
                    style: TextStyle(fontSize: 16, color: Colors.grey),
                  ),
                ],
              ),
            ),
            SizedBox(height: 10),
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image(
                image: AssetImage("assets/images/halfPlayGround.png"),
                fit: BoxFit.cover,
                height: 180,
              ),
            ),
            SizedBox(height: 20),

            // List of halves
            ListView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              padding: EdgeInsets.symmetric(horizontal: 20),
              itemCount: halves.length,
              itemBuilder: (context, index) {
                final isSelected = selectedHalfIndex == index;
                return Stack(
                  clipBehavior: Clip.none,
                  children: [
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          selectedHalfIndex = index;
                        });
                      },
                      child: Container(
                        width: MediaQuery.of(context).size.width*.80,
                        margin: EdgeInsets.only(bottom: 16),
                        padding: EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: isSelected ? Colors.green[50] : Colors.red[50],
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: isSelected ? Colors.green : Colors.red,
                            width: 1.5,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black12,
                              blurRadius: 4,
                              offset: Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Center(
                          child: Text(
                            halves[index],
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: isSelected ? Color(0xff025939): Color(0xff590203),
                            ),
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      right: -10,
                      top: 10,
                      child: GestureDetector(
                        onTap: () {
                          setState(() {
                            selectedHalfIndex = index;
                          });
                        },
                        child: Icon(
                          Icons.sports_soccer,
                          size: 28,
                          color: isSelected ? Colors.green : Colors.grey[400],
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),

            // Next button
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  ElevatedButton(
                    onPressed: selectedHalfIndex == null
                        ? null
                        : () {
                      Navigator.push(context, MaterialPageRoute(builder: (context) => ReservationDetailsScreen(),));
                      print("Selected: ${halves[selectedHalfIndex!]}");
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
                  SizedBox(height: 12),
                  OutlinedButton(
                    onPressed: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => ReservationDetailsScreen(),)),
                    style: OutlinedButton.styleFrom(
                      side: BorderSide(color: Colors.grey[300]!),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      padding: EdgeInsets.symmetric(vertical: 18),
                      minimumSize: Size(double.infinity, 56),
                    ),
                    child: Text(
                      "Skip",
                      style: TextStyle(fontSize: 18, color: Colors.grey[700]),
                    ),
                  ),
                ],
              ),
            ),


          ],
        ),
      ),
    );
  }
}
