import 'package:flutter/material.dart';
import 'package:goalarz/features/user/reservations/reservations_screen.dart';

import '../navigation/main_navigation_screen.dart';

class ReservationCancelled extends StatelessWidget {
  const ReservationCancelled({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18,vertical: 15),
          child: Center(
            child: Column(
              children: [
                SizedBox(
                    height: MediaQuery.of(context).size.height*.05
                ),

                Image(image: AssetImage("assets/images/cub.png"),height: 150,),
                SizedBox(
                    height: MediaQuery.of(context).size.height*.025
                ),
                Center(child: Text("Reservation \nCancelled",style: TextStyle(fontSize: 32,fontWeight: FontWeight.w600),)),
                SizedBox(
                  height: MediaQuery.of(context).size.height*.05
                ),
                RichText(
                  textAlign: TextAlign.center,
                  text: TextSpan(
                    text: 'Your reservation fees shall be refunded to your account within ',
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w400,
                      color: Colors.black,
                    ),
                    children: const [
                      TextSpan(
                        text: '24 hrs!',
                        style: TextStyle(
                          fontSize: 35,
                          fontWeight: FontWeight.w600,
                          color: Colors.black,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                    height: MediaQuery.of(context).size.height*.15
                ),
                ElevatedButton(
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
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF07F26D),
                    minimumSize: const Size(364, 56),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Text(
                    "Back to Fields",
                    style: TextStyle(
                      fontFamily: 'Delight',
                      fontWeight: FontWeight.w600,
                      fontSize: 16,
                      color: Color(0xFF121212),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
