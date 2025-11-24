import 'package:flutter/material.dart';

import '../navigation/main_navigation_screen.dart';

class ReportSubmitted extends StatelessWidget {
  const ReportSubmitted({super.key});

  @override
  Widget build(BuildContext context) {
     final size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: Color(0xfffafafa),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircleAvatar(
                radius: 60,
                backgroundColor: Color(0xffe0efe9),
                child: CircleAvatar(
                  radius: 30,
                  backgroundColor: Color(0xff23a26d),
                  child: Icon(Icons.check, color: Colors.white,size: 30,weight: 50,),
                ),
              ),
              SizedBox(height: 25,),
              Text(
                "Report Submitted!",
                style: TextStyle(
                  fontSize: MediaQuery.of(context).size.width * 0.09,
                  fontWeight: FontWeight.w700,
                  color: Colors.black,
                ),
              ),
              SizedBox(height: 15,),
              Text("Your report has been recorded.!",textAlign: TextAlign.center,),
              Text("Our development shall notify you in case of any amendments!",textAlign: TextAlign.center,),
              SizedBox(height: 70,),
              SizedBox(
                width: double.infinity,
                height: size.height * 0.065,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const MainNavigationScreen(
                          initialIndex: 2,
                        ),
                      ),
                          (route) => false,
                    );
                    // Navigator.push(context, MaterialPageRoute(builder: (_) => const MainNavigationScreen()));
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xff07F26D),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Text(
                    "Back to Fields",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: Colors.black,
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
