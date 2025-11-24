import 'package:flutter/material.dart';

import '../reservations/reservation_cancelled.dart';

class CancelReservationDialog extends StatelessWidget {
  const CancelReservationDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10.9),
      ),
      child: Container(
        width: 367,
        height: 260,
        padding: const EdgeInsets.all(21.8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10.9),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Cancel Reservation?',
              style: TextStyle(
                fontFamily: 'Delight',
                fontWeight: FontWeight.w600,
                fontSize: 23,
                color: Colors.black,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 18),
            const Text(
              'Are you sure you wanna forfeit your kick off?',
              style: TextStyle(
                fontFamily: 'Delight',
                fontWeight: FontWeight.w400,
                fontSize: 21,
                color: Colors.black,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 21.8),
            Container(
              height: 0.6,
              width: double.infinity,
              color: const Color.fromRGBO(18, 18, 18, 0.25),
            ),
            const SizedBox(height: 21.8),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Expanded(
                  child: Container(
                    height: 49.8,
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [
                          Color.fromRGBO(3, 149, 66, 0.25),
                          Color.fromRGBO(7, 242, 109, 0.25),
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(5.45),
                    ),
                    child: TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text(
                        'No',
                        style: TextStyle(
                          fontFamily: 'Delight',
                          fontSize: 21.8,
                          color: Color(0xFF025939),
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 21.8),
                Expanded(
                  child: Container(
                    height: 49.8,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(5.45),
                    ),
                    child: TextButton(
                      onPressed: () {
                        Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => ReservationCancelled(),));
                      },
                      child: const Text(
                        'Yes',
                        style: TextStyle(
                          fontFamily: 'Delight',
                          fontSize: 21.8,
                          color: Colors.black,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
