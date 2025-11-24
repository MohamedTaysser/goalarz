import 'package:flutter/material.dart';
import 'package:goalarz/features/user/balance/send_balance_done_screen.dart';

class SendBalance extends StatelessWidget {
  const SendBalance({super.key, required this.name});
final String? name;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xFFFAFAFA),
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back_ios),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Text(
                  "Send Balance",
                  style: TextStyle(fontSize: 37, fontWeight: FontWeight.w600),
                ),
              ),
              SizedBox(height: 50),
              Text(
                "The amount to be sent:",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.w400),
              ),
              Center(
                child: Container(
                  width: 200,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(9),
                    border: Border.all(color: Colors.grey[400]!),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: Center(
                      child: Text(
                        "100",
                        style: TextStyle(
                          fontSize: 30,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 30),
              Divider(color: Colors.grey[400]),
              SizedBox(height: 20),
              Center(
                child: Text(
                  "Updated balance:",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w400),
                ),
              ),
              SizedBox(height: 10),

              Container(
                width: double.maxFinite,
                decoration: BoxDecoration(
                  color: Color(0xffbdeed2),
                  borderRadius: BorderRadius.circular(9),
                  border: Border.all(color: Color(0xff18cd64)),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(17.0),
                  child: Center(
                    child: Text(
                      "500 EGP",
                      style: TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                        color: Color(0xff025939),
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 20),
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Color(0xFF07F26D),
                  border: Border.all(color: Color(0xFF07F26D)),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: MaterialButton(
                  onPressed: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => SendBalanceDoneScreen(name: name!,),),);
                  },
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Text(
                    "Send",
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Color(0xFFFAFAFA),
                  border: Border.all(color: Colors.grey), // لون الخلفية
                  borderRadius: BorderRadius.circular(8),
                ),
                child: MaterialButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Text(
                    "Back",
                    style: TextStyle(
                      color: Colors.black, // لون النص
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
