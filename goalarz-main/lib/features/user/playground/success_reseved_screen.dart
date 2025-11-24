import 'package:flutter/material.dart';
import '../community_vote/community_voty_screen1.dart';

class SuccessReservedScreen extends StatefulWidget {
  const SuccessReservedScreen({super.key});

  @override
  State<SuccessReservedScreen> createState() => _SuccessReservedScreenState();
}

class _SuccessReservedScreenState extends State<SuccessReservedScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(Duration(seconds: 5), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const CommunityVoteScreen1()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xfffafafa),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                CircleAvatar(
                  radius: 70,
                  backgroundColor: Color(0xffe0efe9),
                  child: CircleAvatar(
                    radius: 35,
                    backgroundColor: Color(0xff23a26d),
                    child: Icon(Icons.check, color: Colors.white, size: 30),
                  ),
                ),
                SizedBox(height: 25),
                Text(
                  "Field Reserved!",
                  style: TextStyle(
                    fontSize: MediaQuery.of(context).size.width * 0.09,
                    fontWeight: FontWeight.w700,
                    color: Colors.black,
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 10),
                Text(
                  "Your seats has been \nreserved successfully!",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 16, color: Colors.black54),
                ),
                SizedBox(height: 60),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
