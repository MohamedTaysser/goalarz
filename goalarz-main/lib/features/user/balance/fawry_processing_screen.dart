import 'dart:async';
import 'package:flutter/material.dart';
import 'package:goalarz/features/user/balance/wallet_recharge_screen.dart';

class FawryProcessingScreen extends StatefulWidget {
  const FawryProcessingScreen({super.key});

  @override
  State<FawryProcessingScreen> createState() => _FawryProcessingScreenState();
}

class _FawryProcessingScreenState extends State<FawryProcessingScreen> {
  @override
  void initState() {
    super.initState();
    Timer(const Duration(seconds: 5), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => const WalletRechargeScreen(),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
        child: SizedBox(
          height: 56,
          width: double.infinity,
          child: OutlinedButton(
            onPressed: () => Navigator.pop(context),
            style: OutlinedButton.styleFrom(
              side: const BorderSide(
                color: Color.fromRGBO(18, 18, 18, 0.25),
                width: 0.5,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: const Text(
              "Back",
              style: TextStyle(
                fontFamily: 'Delight',
                fontSize: 16,
                color: Color.fromRGBO(18, 18, 18, 0.25),
              ),
            ),
          ),
        ),
      ),

      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  "Transaction’s reference number:",
                  style: TextStyle(
                    fontFamily: 'Delight',
                    fontSize: 16,
                    color: Color(0xFF121212),
                  ),
                ),
                const SizedBox(height: 40),

                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: const Color(0xFF025939),
                      width: 0.5,
                    ),
                    borderRadius: BorderRadius.circular(8),
                    color: const Color(0xffd5f6e4),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.12),
                        blurRadius: 4,
                        offset: const Offset(0, 0),
                      ),
                    ],
                  ),
                  child: const Text(
                    "2994877",
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 48,
                      color: Color(0xFF025939),
                    ),
                  ),
                ),

                const SizedBox(height: 40),

                const Text(
                  "P.S: You can pay using the reference number through any Fawry channels or outlets, or via the Fawry app. To avoid order cancellation, please complete the payment within the specified time.",
                  style: TextStyle(
                    fontFamily: 'Delight',
                    fontWeight: FontWeight.w400,
                    fontSize: 14,
                    color: Color(0xFF121212),
                    height: 1.4,
                  ),
                  textAlign: TextAlign.center,
                ),

                const SizedBox(height: 30),

                const Text(
                  "Processing...",
                  style: TextStyle(
                    fontFamily: 'Delight',
                    fontWeight: FontWeight.w600,
                    fontSize: 24,
                    color: Color.fromRGBO(18, 18, 18, 0.25),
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
