import 'dart:async';
import 'package:flutter/material.dart';
import 'package:goalarz/features/user/community_vote/community_voty_screen1.dart';

class ReservationSuccessful extends StatefulWidget {
  const ReservationSuccessful({super.key});

  @override
  State<ReservationSuccessful> createState() => _ReservationSuccessfulState();
}

class _ReservationSuccessfulState extends State<ReservationSuccessful> {
  @override
  void initState() {
    super.initState();

    Future.delayed(const Duration(seconds: 5), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const CommunityVoteScreen1()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfffafafa),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // ✅ دائرة التأكيد
              CircleAvatar(
                radius: 60,
                backgroundColor: const Color(0xffe0efe9),
                child: CircleAvatar(
                  radius: 30,
                  backgroundColor: const Color(0xff23a26d),
                  child: const Icon(
                    Icons.check,
                    color: Colors.white,
                    size: 35,
                  ),
                ),
              ),
              const SizedBox(height: 25),

              Text(
                "Field Reserved!",
                style: TextStyle(
                  fontSize: MediaQuery.of(context).size.width * 0.09,
                  fontWeight: FontWeight.w700,
                  color: Colors.black,
                ),
              ),
              const SizedBox(height: 10),

              const Text(
                "The reservation ownership has been redirected to you!",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.black54,
                ),
              ),

              const SizedBox(height: 60),

            ],
          ),
        ),
      ),
    );
  }
}
