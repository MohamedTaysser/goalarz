import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final TextEditingController whatsappController =
  TextEditingController(text: "0114 016 9173");
  final TextEditingController phoneController =
  TextEditingController(text: "0121 822 1753");
  final TextEditingController locationController =
  TextEditingController(text: "Alex, Smoha");
  final TextEditingController usernameController =
  TextEditingController(text: "ElNasr");
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  String selectedRole = "Player";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Column(
            children: [
              Stack(
                clipBehavior: Clip.none,
                children: [
                  Container(
                    height: 120,
                    decoration: const BoxDecoration(
                      borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(15),
                        bottomRight: Radius.circular(15),
                      ),
                      gradient: LinearGradient(
                        colors: [Color(0xff04BF56), Color(0xff025939)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                    ),
                  ),
                  Positioned(
                    left: 10,
                    top: 10,
                    child: IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.arrow_back_ios_new,),
                    ),
                  ),
                  // const Positioned(
                  //   top: 55,
                  //   left: 0,
                  //   right: 0,
                  //   child: Center(
                  //     child: Text(
                  //       "Edit Profile",
                  //       style: TextStyle(
                  //         fontSize: 22,
                  //         color: Colors.white,
                  //         fontWeight: FontWeight.w600,
                  //       ),
                  //     ),
                  //   ),
                  // ),
                  Positioned(
                    top: 75,
                    left: 0,
                    right: 0,
                    child: CircleAvatar(
                      radius: 50,
                      // backgroundColor: Colors.b,
                      child: CircleAvatar(
                        radius: 48,
                        backgroundImage:
                        const AssetImage("assets/images/image.png"),
                      ),
                    ),
                  ),
                  Positioned(
                    top: 135,
                    right: MediaQuery.of(context).size.width / 2 - 60,
                    child: Container(
                      width: 38,
                      height: 38,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: LinearGradient(
                          colors: [Color(0xFF039542), Color(0xFF07F26D)],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                      ),
                      child: const Icon(Icons.photo,
                           size: 22),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 80),

              // 🟩 Username
              _labeledTextField("Username", usernameController),
              const SizedBox(height: 24),

              // 🟩 Info Section
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _sectionTitle('Info.'),
                    const SizedBox(height: 20),

                    _infoRow(
                        icon: FontAwesomeIcons.whatsapp,
                        title: "Whatsapp No.",
                        controller: whatsappController),
                    const SizedBox(height: 20),

                    _infoRow(
                        icon: FontAwesomeIcons.phone,
                        title: "Phone No.",
                        controller: phoneController),
                    const SizedBox(height: 20),

                    _infoRow(
                        icon: Icons.location_on_outlined,
                        title: "Location",
                        controller: locationController),
                  ],
                ),
              ),

              const SizedBox(height: 32),

              // 🟩 Email & Password
              _labeledTextField("Email", emailController),
              const SizedBox(height: 16),
              _labeledTextField("Password", passwordController, isPassword: true),
              const SizedBox(height: 32),

              // 🟩 Role
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _titleWithIcon('Role'),
                    const SizedBox(height: 12),
                    Container(
                      height: 155,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(
                          color: Colors.black.withOpacity(0.25),
                          width: 0.5,
                        ),
                      ),
                      child: Column(
                        children: [
                          _roleButton("Player", Icons.sports_soccer),
                          const SizedBox(height: 12),
                          _roleButton("Goalkeeper", Icons.sports_handball),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 40),

              // 🟩 Buttons
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  children: [
                    SizedBox(
                      width: double.infinity,
                      height: 56,
                      child: ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF07F26D),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        child: const Text(
                          "Save Changes",
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 16,
                            color: Colors.black,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      width: double.infinity,
                      height: 56,
                      child: OutlinedButton(
                        onPressed: () => Navigator.pop(context),
                        style: OutlinedButton.styleFrom(
                          side: const BorderSide(color: Colors.grey),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        child: const Text(
                          "Cancel",
                          style: TextStyle(
                            fontWeight: FontWeight.w500,
                            fontSize: 16,
                            color: Colors.black87,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 40),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // 🔹 عنوان القسم
  Widget _sectionTitle(String title) {
    return Row(
      children: [
        const Icon(Icons.info_outline, color: Colors.black),
        const SizedBox(width: 8),
        Text(
          title,
          style: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w600,
            color: Colors.black,
          ),
        ),
      ],
    );
  }

  // 🔹 عنوان الـ Role
  Widget _titleWithIcon(String title) {
    return Row(
      children: [
        const Icon(Icons.account_box_outlined, color: Colors.black),
        const SizedBox(width: 8),
        Text(
          title,
          style: const TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w600,
            color: Colors.black,
          ),
        ),
      ],
    );
  }

  // 🔹 صف المعلومات مع + و − بجانب التكست
  Widget _infoRow({
    required IconData icon,
    required String title,
    required TextEditingController controller,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // العنوان + علامة +
        Row(
          children: [
            Icon(icon, color: Colors.black87, size: 18),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 16,
                  color: Colors.black87,
                ),
              ),
            ),
            const Icon(Icons.add, color: Colors.grey),
          ],
        ),
        const SizedBox(height: 8),
        // TextField + علامة −
        Row(
          children: [
            Expanded(
              child: TextFormField(
                controller: controller,
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.white,
                  contentPadding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide:
                    const BorderSide(color: Color(0xFFDDDDDD), width: 0.8),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide:
                    const BorderSide(color: Color(0xff04BF56), width: 1.2),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 8),
            const Icon(Icons.remove, color: Colors.grey),
          ],
        ),
      ],
    );
  }

  // 🔹 لابل وتكست فيلد للـ Username / Email / Password
  Widget _labeledTextField(String label, TextEditingController controller,
      {bool isPassword = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Row(
        children: [
          Text(
            "$label:",
            style: const TextStyle(
              fontWeight: FontWeight.w700,
              fontSize: 15,
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: TextFormField(
              obscureText: isPassword,
              controller: controller,
              decoration: InputDecoration(
                filled: true,
                fillColor: Colors.white,
                contentPadding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide:
                  const BorderSide(color: Color(0xFFDDDDDD), width: 0.8),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide:
                  const BorderSide(color: Color(0xff04BF56), width: 1.2),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _roleButton(String title, IconData icon) {
    final isSelected = selectedRole == title;
    return GestureDetector(
      onTap: () {
        setState(() => selectedRole = title);
      },
      child: Container(
        width: double.infinity,
        height: 55,
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF07F26D) : Colors.white,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: Colors.black12),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: Colors.black),
            const SizedBox(width: 10),
            Text(
              title,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Colors.black,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
