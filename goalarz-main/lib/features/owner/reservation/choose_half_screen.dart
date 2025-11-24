import 'package:flutter/material.dart';
import 'package:goalarz/features/owner/reservation/succes_reservation_owner_screen.dart';

class ChooseHalfScreen extends StatefulWidget {
  const ChooseHalfScreen({super.key});

  @override
  State<ChooseHalfScreen> createState() => _ChooseHalfScreenState();
}

class _ChooseHalfScreenState extends State<ChooseHalfScreen> {
  int? selectedHalfIndex=0;
  final List<String> halves = ["First Half", "Second Half"];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          SizedBox(height: 95),
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Image(
              image: AssetImage("assets/images/halfPlayGround.png"),
              fit: BoxFit.cover,
              height: 180,
            ),
          ),
          SizedBox(height: 20),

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

          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                ElevatedButton(
                  onPressed: selectedHalfIndex == null
                      ? null
                      : () {
                    Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => SuccesReservationOwnerScreen(),));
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
                  onPressed: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => SuccesReservationOwnerScreen(),)),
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
    );
  }
}
