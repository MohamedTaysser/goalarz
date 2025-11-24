import 'package:flutter/material.dart';
import '../../../core/app_colors.dart';
import '../../custom_widgets/custom_button.dart';
import '../otp_protocol.dart';

class SignUpCont2 extends StatefulWidget {
  const SignUpCont2({super.key});

  @override
  State<SignUpCont2> createState() => _SignUpCont2State();
}

class _SignUpCont2State extends State<SignUpCont2> {
  String selectedRole = "Player";
  String? selectedCity;

  final List<String> cities = [
    "Cairo",
    "Alexandria",
    "Giza",
    "Dakahlia",
    "Sharqia",
    "Qalyubia",
    "Gharbia",
    "Monufia",
    "Beheira",
    "Kafr El Sheikh",
    "Aswan",
    "Asyut",
    "Beni Suef",
    "Fayoum",
    "Minya",
    "Sohag",
    "Qena",
    "Luxor",
    "Red Sea",
    "Ismailia",
    "Suez",
    "Port Said",
    "North Sinai",
    "South Sinai",
    "Matrouh",
    "New Valley"
  ];

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final titleSize = (size.width * 0.05).clamp(18.0, 24.0);
    final textSize = (size.width * 0.04).clamp(14.0, 18.0);
    final spacing = size.height * 0.025;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(
            horizontal: size.width * 0.06,
            vertical: size.height * 0.03,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: spacing * 0.5),
              Text(
                "City:",
                style: TextStyle(
                  fontSize: titleSize,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textBlack,
                ),
              ),
              SizedBox(height: spacing * 0.5),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  border: Border.all(color: AppColors.borderLight),
                  borderRadius: BorderRadius.circular(8),
                  color: AppColors.white,
                ),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    value: selectedCity,
                    hint: const Text(
                      "Select your city",
                      style: TextStyle(color: AppColors.textGrey),
                    ),
                    isExpanded: true,
                    icon: const Icon(Icons.arrow_drop_down),
                    items: cities.map((city) {
                      return DropdownMenuItem<String>(
                        value: city,
                        child: Text(city, style: TextStyle(fontSize: textSize)),
                      );
                    }).toList(),
                    onChanged: (value) {
                      setState(() => selectedCity = value);
                    },
                  ),
                ),
              ),
              SizedBox(height: spacing * 2),
              Text(
                "Player Role:",
                style: TextStyle(
                  fontSize: titleSize,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textBlack,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                "Choose your preferred role as a football player:",
                style: TextStyle(
                  fontSize: textSize - 2,
                  fontWeight: FontWeight.w400,
                  color: AppColors.textGrey,
                ),
              ),
              SizedBox(height: spacing * 1.2),
              _roleButton("Player", Icons.sports_soccer),
              SizedBox(height: spacing * 0.7),
              _roleButton("Goalkeeper", Icons.sports_handball),
              SizedBox(height: spacing * 3.5),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.fromLTRB(
          size.width * 0.06,
          8,
          size.width * 0.06,
          size.height * 0.02,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CustomButton(
              text: "Next",
              onPressed: () {
                if (selectedCity == null) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      backgroundColor: AppColors.textBlack,
                      content: Text(
                        "Please select your city",
                        style: TextStyle(color: AppColors.white),
                      ),
                    ),
                  );
                  return;
                }
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const OtpProtocol(),
                  ),
                );
              },
              height: size.height * 0.065,
              fontSize: textSize + 1,
              color: AppColors.primary,
              textColor: AppColors.textBlack,
            ),
            SizedBox(height: spacing * 0.7),
            CustomButton(
              text: "Back",
              isOutlined: true,
              onPressed: () => Navigator.pop(context),
              height: size.height * 0.065,
              fontSize: textSize + 1,
              borderColor: AppColors.borderLight,
              textColor: AppColors.textDark,
            ),
          ],
        ),
      ),
    );
  }

  Widget _roleButton(String title, IconData icon) {
    final isSelected = selectedRole == title;
    return GestureDetector(
      onTap: () => setState(() => selectedRole = title),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        width: double.infinity,
        height: 55,
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary : AppColors.white,
          border: Border.all(
            color: isSelected ? AppColors.borderGreen : AppColors.borderLight,
            width: isSelected ? 1.5 : 1,
          ),
          borderRadius: BorderRadius.circular(8),
          boxShadow: isSelected
              ? [
            BoxShadow(
              color: AppColors.primary.withOpacity(0.15),
              blurRadius: 6,
              offset: const Offset(0, 3),
            ),
          ]
              : [],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              color: isSelected ? AppColors.textBlack : AppColors.textGrey,
            ),
            const SizedBox(width: 10),
            Text(
              title,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: isSelected ? AppColors.textBlack : AppColors.textGrey,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
