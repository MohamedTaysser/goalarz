import 'package:flutter/material.dart';
import '../dialoge/cancel_reservation_dialog.dart';

class FlashDetailsScreen extends StatelessWidget {
  const FlashDetailsScreen({super.key});

  final List<String> selectedImages = const [
    "https://cdn-icons-png.flaticon.com/512/147/147144.png",
    "https://cdn-icons-png.flaticon.com/512/147/147140.png",
    "https://cdn-icons-png.flaticon.com/512/147/147142.png",
    "https://cdn-icons-png.flaticon.com/512/147/147145.png",
    "https://cdn-icons-png.flaticon.com/512/147/147148.png",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back_ios),
        ),
        backgroundColor: const Color(0xFFFAFAFA),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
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
                SizedBox(
                  height:MediaQuery.of(context).size.width*.05,
                ),
                SizedBox(
                  width: MediaQuery.of(context).size.width*.5,
                    child: Divider(color: Colors.grey[400],)),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    RichText(
                      textAlign: TextAlign.center,
                      text: TextSpan(
                        text: "Facility: ",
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
                Row(
                  children: const [
                    Text(
                      'Field Type: ',
                      style: TextStyle(
                        fontFamily: 'Delight',
                        fontWeight: FontWeight.w700,
                        fontSize: 16,
                        color: Color(0xFF121212),
                      ),
                    ),
                    SizedBox(width: 8),
                    Text(
                      '5 vs 5',
                      style: TextStyle(
                        fontWeight: FontWeight.w300,
                        fontSize: 16,
                        color: Color(0xFF121212),
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    const Text(
                      'Teams:',
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 16,
                        color: Color(0xFF121212),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Padding(
                      padding: const EdgeInsets.all(5.0),
                      child: Center(
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            border: BoxBorder.all(color: Colors.green),
                            color: Colors.white,
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(10.0),
                            child: Row(
                              spacing: 5,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: List.generate(
                                selectedImages.length,
                                (i) => _buildTeamMember(selectedImages[i]),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                Row(
                  children: const [
                    Text(
                      'Date:',
                      style: TextStyle(
                        fontFamily: 'Delight',
                        fontWeight: FontWeight.w700,
                        fontSize: 16,
                        color: Color(0xFF121212),
                      ),
                    ),
                    SizedBox(width: 8),
                    Text(
                      'Monday - 25 September 2025',
                      style: TextStyle(
                        fontWeight: FontWeight.w300,
                        fontSize: 16,
                        color: Color(0xFF121212),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  children: const [
                    Text(
                      'Hours:',
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 16,
                        color: Color(0xFF121212),
                      ),
                    ),
                    SizedBox(width: 8),
                    Text(
                      '12:00 PM - 2:00 PM',
                      style: TextStyle(
                        fontWeight: FontWeight.w300,
                        fontSize: 16,
                        color: Color(0xFF121212),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                const SizedBox(height: 8),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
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
                SizedBox(height: MediaQuery.of(context).size.width * .02),
                SizedBox(
                  width: MediaQuery.of(context).size.width * .5,
                  child: Divider(color: Colors.grey[400]),
                ),
                SizedBox(height: MediaQuery.of(context).size.width * .02),
                OutlinedButton(
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (context) => const CancelReservationDialog(),
                    );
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
                    "Cancel Reservation",
                    style: TextStyle(
                      fontFamily: 'Delight',
                      fontWeight: FontWeight.w400,
                      fontSize: 16,
                      color: Color(0xFF121212),
                    ),
                  ),
                ),

                RichText(
                  textAlign: TextAlign.center,
                  text: TextSpan(
                    text: "P.S: ",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: Colors.black,
                    ),
                    children: const [
                      TextSpan(
                        text:
                        "Cancellation isn’t available for matches that are less than ",
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w400,
                          color: Colors.black,
                        ),
                      ),
                      TextSpan(
                        text: "48 ",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: Colors.black,
                        ),
                      ),
                      TextSpan(
                        text: "away from happening",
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
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTeamMember(String imageUrl) {
    return CircleAvatar(radius: 18, backgroundImage: NetworkImage(imageUrl));
  }
}
