import 'dart:io';
import 'package:flutter/material.dart';
import 'package:goalarz/features/login_signup/signup/signup_cont2.dart';
import 'package:image_picker/image_picker.dart';
import '../../custom_widgets/custom_button.dart';
import '../../../core/app_colors.dart';

class SignUpCont1 extends StatefulWidget {
  const SignUpCont1({super.key});

  @override
  State<SignUpCont1> createState() => _SignUpCont1State();
}

class _SignUpCont1State extends State<SignUpCont1> {
  File? _image;
  String? selectedDay;
  String? selectedMonth;
  String? selectedYear;

  final List<String> days =
  List.generate(31, (index) => (index + 1).toString().padLeft(2, '0'));
  final List<String> months =
  List.generate(12, (index) => (index + 1).toString().padLeft(2, '0'));
  final List<String> years =
  List.generate(80, (index) => (2025 - index).toString());

  Future<void> _pickImage(ImageSource source) async {
    try {
      final img = ImagePicker();
      final imgPick = await img.pickImage(source: source, imageQuality: 75);
      if (imgPick == null) return;
      setState(() => _image = File(imgPick.path));
    } catch (e) {
      debugPrint("Error picking image: $e");
    }
  }

  void _showImagePickerDialog() {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.photo_library, color: AppColors.textBlack),
              title: const Text('Choose from Gallery'),
              onTap: () {
                Navigator.pop(context);
                _pickImage(ImageSource.gallery);
              },
            ),
            ListTile(
              leading: const Icon(Icons.camera_alt, color: AppColors.textBlack),
              title: const Text('Take a Photo'),
              onTap: () {
                Navigator.pop(context);
                _pickImage(ImageSource.camera);
              },
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final double titleSize = (size.width * 0.06).clamp(18.0, 28.0);
    final double textSize = (size.width * 0.04).clamp(14.0, 18.0);
    final double spacing = size.height * 0.025;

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
              Text(
                "Profile Picture:",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: titleSize,
                ),
              ),
              SizedBox(height: spacing),
              Center(
                child: Stack(
                  children: [
                    CircleAvatar(
                      radius: size.width * 0.22,
                      backgroundColor: AppColors.borderGrey,
                      backgroundImage: _image != null ? FileImage(_image!) : null,
                      child: _image == null
                          ? const Icon(Icons.person,
                          size: 80, color: AppColors.textGrey)
                          : null,
                    ),
                    Positioned(
                      bottom: 8,
                      right: 8,
                      child: InkWell(
                        onTap: _showImagePickerDialog,
                        child: Container(
                          padding: const EdgeInsets.all(8),
                          decoration: const BoxDecoration(
                            color: AppColors.primary,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(Icons.camera_alt,
                              color: AppColors.white, size: 20),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: spacing * 1.5),
              Text(
                "Birth Date:",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: titleSize,
                ),
              ),
              SizedBox(height: spacing * 0.5),
              Row(
                children: [
                  Expanded(
                    child: _buildDropdown("DD", days, selectedDay,
                            (value) => setState(() => selectedDay = value)),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: _buildDropdown("MM", months, selectedMonth,
                            (value) => setState(() => selectedMonth = value)),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: _buildDropdown("YYYY", years, selectedYear,
                            (value) => setState(() => selectedYear = value)),
                  ),
                ],
              ),
              SizedBox(height: spacing * 2),
              CustomButton(
                text: "Next",
                onPressed: () {
                  if (selectedDay == null ||
                      selectedMonth == null ||
                      selectedYear == null) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        backgroundColor: AppColors.textBlack,
                        content: Text(
                          "Please select your full birth date",
                          style: TextStyle(color: AppColors.white),
                        ),
                      ),
                    );
                    return;
                  }
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const SignUpCont2(),
                    ),
                  );
                },
                height: size.height * 0.065,
                fontSize: textSize,
                color: AppColors.primary,
                textColor: AppColors.textBlack,
              ),
              SizedBox(height: spacing),
              CustomButton(
                text: "Back",
                isOutlined: true,
                onPressed: () => Navigator.pop(context),
                height: size.height * 0.065,
                fontSize: textSize,
                borderColor: AppColors.borderLight,
                textColor: AppColors.textDark,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDropdown(String label, List<String> items, String? selected,
      Function(String?) onChanged) {
    return Container(
      height: 55,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: AppColors.white,
        border: Border.all(color: AppColors.borderLight),
        borderRadius: BorderRadius.circular(8),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: selected,
          hint: Text(label, style: const TextStyle(color: AppColors.textGrey)),
          isExpanded: true,
          icon: const Icon(Icons.arrow_drop_down, color: AppColors.textGrey),
          items: items
              .map((value) => DropdownMenuItem<String>(
            value: value,
            child: Text(value),
          ))
              .toList(),
          onChanged: onChanged,
        ),
      ),
    );
  }
}
