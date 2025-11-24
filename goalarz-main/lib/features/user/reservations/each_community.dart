import 'package:flutter/material.dart';

class EachCommunity extends StatelessWidget {
  const EachCommunity({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
      body: Column(
        children: [
          Image(image: AssetImage("assetName")),
          Text("Flash Player Cancelled",style: TextStyle(fontSize: 30,fontWeight: FontWeight.w600),),
          SizedBox(
            height: 50,
          ),
          Text("Your reservation fees shall be refunded to your account within",style: TextStyle(fontSize: 22,fontWeight: FontWeight.w400),),
          Text("24 hrs!",style: TextStyle(fontSize: 35,fontWeight: FontWeight.w600),),
          SizedBox(
            height: 50,
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => EachCommunity(),
                ),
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
              "Back to Reservations",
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
    );
  }
}
