import 'package:flutter/material.dart';
import '../../../core/app_colors.dart';
import '../../custom_widgets/custom_button.dart';
import '../signup/signup_done.dart';
import 'widgets/custom_digit.dart';

class VerticalScreen extends StatelessWidget {
  const VerticalScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final titleSize = (size.width * 0.1).clamp(28.0, 46.0);
    final textSize = (size.width * 0.04).clamp(14.0, 18.0);
    final spacing = size.height * 0.03;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(
            horizontal: size.width * 0.08,
            vertical: size.height * 0.04,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                "OTP Protocol",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: titleSize,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textBlack,
                ),
              ),
              SizedBox(height: spacing * 2),
              RichText(
                textAlign: TextAlign.center,
                text: TextSpan(
                  text: "A code of 6 digits was sent to ",
                  style: TextStyle(
                    fontSize: textSize,
                    fontWeight: FontWeight.w500,
                    color: AppColors.textBlack,
                  ),
                  children: const [
                    TextSpan(
                      text: "+0121 822 1753",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textBlack,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: spacing * 1.5),
              Wrap(
                alignment: WrapAlignment.center,
                spacing: size.width * 0.03,
                runSpacing: 10,
                children: const [
                  CustomDigit(),
                  CustomDigit(),
                  CustomDigit(),
                  Text(
                    "-",
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.w300,
                      color: AppColors.textBlack,
                    ),
                  ),
                  CustomDigit(),
                  CustomDigit(),
                  CustomDigit(),
                ],
              ),
              SizedBox(height: spacing),
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () {},
                  child: Text(
                    "Resend Code",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textBlack,
                    ),
                  ),
                ),
              ),
              SizedBox(height: spacing * 5),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.fromLTRB(
          size.width * 0.08,
          8,
          size.width * 0.08,
          size.height * 0.03,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CustomButton(
              text: "Confirm",
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const SignUpDone(),
                  ),
                );
              },
              height: size.height * 0.065,
              fontSize: textSize + 1,
              color: AppColors.primary,
              textColor: AppColors.textBlack,
            ),
            SizedBox(height: spacing * 0.8),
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
    );
  }
}
