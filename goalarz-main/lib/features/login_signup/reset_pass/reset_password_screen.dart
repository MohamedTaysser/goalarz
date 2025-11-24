import 'package:flutter/material.dart';
import '../../../core/app_colors.dart';
import '../../custom_widgets/custom_button.dart';
import '../login/login_screen.dart';
import '../vertical/widgets/custom_digit.dart';

class ResetPasswordScreen extends StatelessWidget {
  const ResetPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final maxW = constraints.maxWidth;
            final maxH = constraints.maxHeight;
            final titleSize = (maxW * 0.1).clamp(28, 48);
            final textSize = (maxW * 0.04).clamp(14.0, 18.0);
            final spacing = maxH * 0.025;

            return Center(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(
                  horizontal: maxW * 0.08,
                  vertical: maxH * 0.04,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      "Reset \nPassword",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: titleSize.toDouble(),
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
                          fontSize: textSize - 2,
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
                      spacing: maxW * 0.02,
                      children: const [
                        CustomDigit(),
                        CustomDigit(),
                        CustomDigit(),
                        Text(
                          "-",
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.w300,
                            color: AppColors.textBlack,
                          ),
                        ),
                        CustomDigit(),
                        CustomDigit(),
                        CustomDigit(),
                      ],
                    ),
                    SizedBox(height: spacing * 1.5),
                    Align(
                      alignment: Alignment.centerRight,
                      child: TextButton(
                        onPressed: () {},
                        child: Text(
                          "Resend code",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            color: AppColors.textBlack,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: spacing * 3),
                    CustomButton(
                      text: "Reset Password",
                      onPressed: () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const LoginScreen(),
                          ),
                        );
                      },
                      height: maxH * 0.065,
                      fontSize: textSize,
                      color: AppColors.primary,
                      textColor: AppColors.textBlack,
                    ),
                    SizedBox(height: spacing),
                    CustomButton(
                      text: "Back",
                      isOutlined: true,
                      onPressed: () => Navigator.pop(context),
                      height: maxH * 0.065,
                      fontSize: textSize,
                      borderColor: AppColors.borderLight,
                      textColor: AppColors.textDark,
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
