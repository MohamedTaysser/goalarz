import 'package:flutter/material.dart';
import '../custom_widgets/custom_text_form_field.dart';
import 'vertical/vertical_screen.dart';

class OtpProtocol extends StatelessWidget {
  const OtpProtocol({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final double titleSize = (size.width * 0.1).clamp(28.0, 42.0);
    final double textSize = (size.width * 0.04).clamp(14.0, 18.0);
    final double spacing = size.height * 0.03;

    return Scaffold(
      backgroundColor: const Color(0xffFAFAFA),

      // ✅ محتوى الصفحة الرئيسي
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(
            horizontal: size.width * 0.08,
            vertical: size.height * 0.04,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: spacing * 2),

              // 🔹 العنوان
              Text(
                "OTP Protocol",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: titleSize,
                  fontWeight: FontWeight.w700,
                  color: Colors.black,
                ),
              ),

              SizedBox(height: spacing * 3),

              // 🔹 النص التوضيحي
              Text(
                "Enter your phone number:",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: textSize,
                  fontWeight: FontWeight.w400,
                  color: Colors.black87,
                ),
              ),

              SizedBox(height: spacing),

              CustomTextFormField(
                keyboardType: TextInputType.phone,
                textEditingController: TextEditingController(),
                hintText: "Phone Number",
              ),

              SizedBox(height: spacing * 5),
            ],
          ),
        ),
      ),

      // ✅ الأزرار الثابتة أسفل الشاشة
      bottomNavigationBar: Padding(
        padding: EdgeInsets.fromLTRB(
          size.width * 0.08,
          10,
          size.width * 0.08,
          size.height * 0.03,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              width: double.infinity,
              height: size.height * 0.065,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const VerticalScreen(),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xff07F26D),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: Text(
                  "Send Code",
                  style: TextStyle(
                    fontSize: textSize + 1,
                    fontWeight: FontWeight.w600,
                    color: Colors.black,
                  ),
                ),
              ),
            ),
            SizedBox(height: spacing * 0.8),
            SizedBox(
              width: double.infinity,
              height: size.height * 0.065,
              child: OutlinedButton(
                onPressed: () => Navigator.pop(context),
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(
                    color: Color.fromRGBO(18, 18, 18, 0.25),
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: Text(
                  "Back",
                  style: TextStyle(
                    fontSize: textSize,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xff121212),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
