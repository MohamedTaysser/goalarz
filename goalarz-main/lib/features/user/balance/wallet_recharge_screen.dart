import 'package:flutter/material.dart';
import '../notification/profile_screen.dart';

class WalletRechargeScreen extends StatelessWidget {
  const WalletRechargeScreen({super.key});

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
                  child: Icon(
                    Icons.check,
                    color: Colors.white,
                    size: 30,
                    weight: 50,
                  ),
                ),
              ),
              SizedBox(height: 20),
              Text(
                "Success!",
                style: TextStyle(
                  fontSize: MediaQuery.of(context).size.width * 0.12,
                  fontWeight: FontWeight.w700,
                  color: Colors.black,
                ),
              ),
              SizedBox(height: 35,),
              Text("Your wallet has been recharged: ",style: TextStyle(
                fontSize: MediaQuery.of(context).size.width * 0.045,
                fontWeight: FontWeight.w500,
                color: Colors.black,
              ),),
              Text("150 EGP",style: TextStyle(
                fontSize: MediaQuery.of(context).size.width * 0.11,
                fontWeight: FontWeight.w700,
                color: Colors.black,
              ),),
              SizedBox(height: 100),
              SizedBox(
                width: double.infinity,
                height: size.height * 0.065,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => MyProfileScreen(),));
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xff07F26D),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Text(
                    "Back",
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
