import 'package:flutter/material.dart';
import 'package:goalarz/features/user/market_place/reservation_successful.dart';

class MarketPlaceOfferScreen extends StatelessWidget {
  const MarketPlaceOfferScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
      appBar: AppBar(
        leading: IconButton(onPressed: (){Navigator.pop(context);}, icon: Icon(Icons.arrow_back_ios)),
        backgroundColor: const Color(0xFFFAFAFA),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(vertical: 8, horizontal:18),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    RichText(
                      textAlign: TextAlign.center,
                      text: TextSpan(
                        text: "Name:",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: Colors.black,
                        ),
                        children: const [
                          TextSpan(
                            text: "ElZoz1281",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w400,
                              color: Colors.black,
                            ),
                          ),
                        ],
                      ),
                    ),
                    RichText(
                      textAlign: TextAlign.center,
                      text: TextSpan(
                        text: "Mobile:",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: Colors.black,
                        ),
                        children: const [
                          TextSpan(
                            text: "01255889977",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w400,
                              color: Colors.black,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const Divider(color: Color.fromRGBO(18, 18, 18, 0.25)),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  RichText(
                    textAlign: TextAlign.center,
                    text: TextSpan(
                      text: "Field:",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: Colors.black,
                      ),
                      children: [
                        TextSpan(
                          text: "El Nasr Sporting club",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w400,
                            color: Colors.black,
                          ),
                        ),
                        TextSpan(
                          text: "(Field 1)",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            color: Colors.black,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Image(image: AssetImage("assets/images/status.png")),
                ],
              ),
              const SizedBox(height: 10),
              Container(
                width: 332,
                height: 200,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  image: const DecorationImage(
                    image: AssetImage('assets/images/elnasr.png'),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              const Divider(color: Color.fromRGBO(18, 18, 18, 0.25)),
              Row(
                children: const [
                  Text(
                    "Field Type:",
                    style: TextStyle(fontWeight: FontWeight.w700),
                  ),
                  SizedBox(width: 8),
                  Text(
                    "5 vs 5",
                    style: TextStyle(fontWeight: FontWeight.w300),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                children: const [
                  Text(
                    "Date:",
                    style: TextStyle(fontWeight: FontWeight.w700),
                  ),
                  SizedBox(width: 8),
                  Text(
                    "Monday - 15 Dec 2025",
                    style: TextStyle(fontWeight: FontWeight.w300),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                children: const [
                  Text(
                    "Hours:",
                    style: TextStyle(fontWeight: FontWeight.w700),
                  ),
                  SizedBox(width: 8),
                  Text(
                    "7:00 PM - 9:00 PM",
                    style: TextStyle(fontWeight: FontWeight.w300),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                children: const [
                  Text(
                    "Location:",
                    style: TextStyle(fontWeight: FontWeight.w700),
                  ),
                  SizedBox(width: 8),
                  Flexible(
                    child: Text(
                      "22 El Horreya Avenue, Smouha District, Alexandria, Egypt",
                      style: TextStyle(fontWeight: FontWeight.w300),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              const Divider(color: Color.fromRGBO(18, 18, 18, 0.25)),
              Text(
                "Total Cost:",
                style: TextStyle(
                  fontWeight: FontWeight.w400,
                  fontSize: 18,
                ),
              ),
              SizedBox(height: 4),
              Center(
                child: Text(
                  "600 EGP",
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 48,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              RichText(
                textAlign: TextAlign.center,
                text: TextSpan(
                  text: "Warning: ",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: Colors.black,
                  ),
                  children: const [
                    TextSpan(
                      text: "Reservations you buy are neither tradeable nor cancellable, so don’t take the next move unless you’re completely concerned about this reservation",
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w400,
                        color: Colors.black,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              // Buttons
              Column(
                children: [
                  ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ReservationSuccessful(),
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
                      "Buy",
                      style: TextStyle(
                        fontFamily: 'Delight',
                        fontWeight: FontWeight.w600,
                        fontSize: 16,
                        color: Color(0xFF121212),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  OutlinedButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    style: OutlinedButton.styleFrom(
                      minimumSize: const Size(364, 56),
                      side: const BorderSide(
                        color: Color.fromRGBO(18, 18, 18, 0.25),
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: const Text(
                      "Back",
                      style: TextStyle(
                        fontFamily: 'Delight',
                        fontWeight: FontWeight.w400,
                        fontSize: 16,
                        color: Color(0xFF121212),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}



// class OfferReservation extends StatelessWidget {
//   const OfferReservation({super.key, required this.name, required this.mobile, required this.club, required this.field, required this.fieldType, required this.date, required this.hours, required this.location});
// final String name;
// final String mobile;
// final String club;
//   final String field;
//   final String fieldType;
//   final String date;
//   final String hours;
//   final String location;
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(),
//       backgroundColor: Color(0xfffafafa),
//       body: SafeArea(
//         child: SingleChildScrollView(
//           child: Padding(
//             padding: const EdgeInsets.all(10.0),
//             child: Column(
//               children: [
//                 Row(
//                   children: [
//                     RichText(
//                       textAlign: TextAlign.center,
//                       text: TextSpan(
//                         text: "Name:",
//                         style: TextStyle(
//                           fontSize: 16,
//                           fontWeight: FontWeight.w700,
//                           color: Colors.black,
//                         ),
//                         children: const [
//                           TextSpan(
//                             text: "ElZoz1281",
//                             style: TextStyle(
//                               fontSize: 16,
//                               fontWeight: FontWeight.w700,
//                               color: Colors.black,
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                     RichText(
//                       textAlign: TextAlign.center,
//                       text: TextSpan(
//                         text: "Mobile:",
//                         style: TextStyle(
//                           fontSize: 16,
//                           fontWeight: FontWeight.w700,
//                           color: Colors.black,
//                         ),
//                         children: const [
//                           TextSpan(
//                             text: "Mobile: 01255889977",
//                             style: TextStyle(
//                               fontSize: 16,
//                               fontWeight: FontWeight.w700,
//                               color: Colors.black,
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ],
//                 ),
//                 Row(
//                   children: [
//                     RichText(
//                       textAlign: TextAlign.center,
//                       text: TextSpan(
//                         text: "Field:",
//                         style: TextStyle(
//                           fontSize: 16,
//                           fontWeight: FontWeight.w700,
//                           color: Colors.black,
//                         ),
//                         children: [
//                           TextSpan(
//                             text: "El Nasr Sporting club",
//                             style: TextStyle(
//                               fontSize: 16,
//                               fontWeight: FontWeight.w700,
//                               color: Colors.black,
//                             ),
//                           ),
//                           TextSpan(
//                             text: "(Field 1)",
//                             style: TextStyle(
//                               fontSize: 16,
//                               fontWeight: FontWeight.w700,
//                               color: Colors.black,
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                     Image(image: AssetImage("assets/images/status.png")),
//                   ],
//                 ),
//                 ClipRRect(
//                   borderRadius: BorderRadius.circular(12),
//                   child: Image(
//                     image: AssetImage("assetName"),
//                     fit: BoxFit.cover,
//                   ),
//                 ),
//                 RichText(
//                   textAlign: TextAlign.center,
//                   text: TextSpan(
//                     text: "Field Type:",
//                     style: TextStyle(
//                       fontSize: 16,
//                       fontWeight: FontWeight.w700,
//                       color: Colors.black,
//                     ),
//                     children: const [
//                       TextSpan(
//                         text: "5 vs 5",
//                         style: TextStyle(
//                           fontSize: 16,
//                           fontWeight: FontWeight.w700,
//                           color: Colors.black,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//                 RichText(
//                   textAlign: TextAlign.center,
//                   text: TextSpan(
//                     text: "Date:",
//                     style: TextStyle(
//                       fontSize: 16,
//                       fontWeight: FontWeight.w700,
//                       color: Colors.black,
//                     ),
//                     children: const [
//                       TextSpan(
//                         text: "Monday - 15 Dec 2025",
//                         style: TextStyle(
//                           fontSize: 16,
//                           fontWeight: FontWeight.w700,
//                           color: Colors.black,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//                 RichText(
//                   textAlign: TextAlign.center,
//                   text: TextSpan(
//                     text: "Hours:",
//                     style: TextStyle(
//                       fontSize: 16,
//                       fontWeight: FontWeight.w700,
//                       color: Colors.black,
//                     ),
//                     children: const [
//                       TextSpan(
//                         text: " 7:00 PM - 9:00 PM",
//                         style: TextStyle(
//                           fontSize: 16,
//                           fontWeight: FontWeight.w700,
//                           color: Colors.black,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//                 RichText(
//                   textAlign: TextAlign.center,
//                   text: TextSpan(
//                     text: "Location:",
//                     style: TextStyle(
//                       fontSize: 16,
//                       fontWeight: FontWeight.w700,
//                       color: Colors.black,
//                     ),
//                     children: const [
//                       TextSpan(
//                         text:
//                             "22 El Horreya Avenue, Smouha District, Alexandria, Egypt",
//                         style: TextStyle(
//                           fontSize: 16,
//                           fontWeight: FontWeight.w700,
//                           color: Colors.black,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//                 Divider(),
//                 Text(
//                   "Total Cost:",
//                   style: TextStyle(fontSize: 16, fontWeight: FontWeight.w400),
//                 ),
//                 Text(
//                   "600 EGP",
//                   style: TextStyle(fontSize: 30, fontWeight: FontWeight.w700),
//                 ),
//                 RichText(
//                   textAlign: TextAlign.center,
//                   text: TextSpan(
//                     text: "Warning:",
//                     style: TextStyle(
//                       fontSize: 16,
//                       fontWeight: FontWeight.w700,
//                       color: Colors.black,
//                     ),
//                     children: const [
//                       TextSpan(
//                         text:
//                             "Reservations you buy are neither tradeable nor cancellable, so don’t take the next move unless you’re completely concerned about this reservation",
//                         style: TextStyle(
//                           fontSize: 16,
//                           fontWeight: FontWeight.w700,
//                           color: Colors.black,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
