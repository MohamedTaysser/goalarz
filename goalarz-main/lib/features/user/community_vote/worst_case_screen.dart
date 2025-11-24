import 'package:flutter/material.dart';

import '../choose_friends/choose_friends_screen.dart';

class WorstCaseScreen extends StatelessWidget {
  const WorstCaseScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xfffafafa),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15,vertical: 45),
          child: Column(
            children: [
              Text("If other players join the team, your share will be adjusted accordingly, and the amount will be transferred to you directly.",style: TextStyle(fontSize: 18,fontWeight: FontWeight.w400),),
              SizedBox(height: 100,),
              Text("Current Position Cost:",style: TextStyle(fontSize: 16,fontWeight: FontWeight.w400),),
              Text("72 EGP",style: TextStyle(fontSize: 20,fontWeight: FontWeight.w600),),

              SizedBox(height: 100,),
              Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    ElevatedButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => AddFriendsScreen()
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xff07F26D),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        minimumSize: const Size(double.infinity, 56),
                      ),
                      child: const Text(
                        "Done",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                    ),
                    SizedBox(height: 12),
                    OutlinedButton(
                      onPressed: () => Navigator.pop(context),
                      style: OutlinedButton.styleFrom(
                        side: BorderSide(color: Colors.grey[300]!),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        padding: EdgeInsets.symmetric(vertical: 18),
                        minimumSize: Size(double.infinity, 56),
                      ),
                      child: Text(
                        "Back",
                        style: TextStyle(fontSize: 18, color: Colors.grey[700]),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
