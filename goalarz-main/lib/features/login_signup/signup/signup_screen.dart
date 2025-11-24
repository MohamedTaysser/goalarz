import 'package:flutter/material.dart';
import '../../../core/app_colors.dart';
import '../../custom_widgets/custom_text_form_field.dart';
import '../../custom_widgets/custom_button.dart';
import '../login/login_screen.dart';
import 'signup_account1.dart';

class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final titleSize = (size.width * 0.08).clamp(26.0, 36.0);
    final textSize = (size.width * 0.04).clamp(14.0, 18.0);
    final spacing = size.height * 0.025;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              padding: EdgeInsets.symmetric(
                horizontal: size.width * 0.06,
                vertical: spacing,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: spacing),
                  Center(
                    child: Text(
                      "Create Account",
                      style: TextStyle(
                        fontSize: titleSize,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textBlack,
                      ),
                    ),
                  ),
                  SizedBox(height: spacing * 1.5),
                  Column(
                    children: [
                      CustomTextFormField(
                        keyboardType: TextInputType.phone,
                        textEditingController: TextEditingController(),
                        hintText: "Phone Number",
                      ),
                      SizedBox(height: spacing * 0.4),
                      CustomTextFormField(
                        keyboardType: TextInputType.phone,
                        textEditingController: TextEditingController(),
                        hintText: "WhatsApp Number",
                      ),
                      SizedBox(height: spacing * 0.4),
                      CustomTextFormField(
                        keyboardType: TextInputType.text,
                        textEditingController: TextEditingController(),
                        hintText: "Username",
                      ),
                      SizedBox(height: spacing * 0.4),
                      CustomTextFormField(
                        keyboardType: TextInputType.emailAddress,
                        textEditingController: TextEditingController(),
                        hintText: "Email",
                      ),
                      SizedBox(height: spacing * 0.4),
                      CustomTextFormField(
                        keyboardType: TextInputType.visiblePassword,
                        textEditingController: TextEditingController(),
                        hintText: "Password",
                      ),
                      SizedBox(height: spacing * 0.4),
                      CustomTextFormField(
                        keyboardType: TextInputType.visiblePassword,
                        textEditingController: TextEditingController(),
                        hintText: "Confirm Password",
                      ),
                    ],
                  ),
                  SizedBox(height: spacing * 2),
                  CustomButton(
                    text: "Next",
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const SignUpCont1(),
                        ),
                      );
                    },
                    height: size.height * 0.065,
                    fontSize: textSize + 1,
                    color: AppColors.primary,
                    textColor: AppColors.textBlack,
                  ),
                  SizedBox(height: spacing * 1.5),
                  Center(
                    child: Wrap(
                      alignment: WrapAlignment.center,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Text(
                          "Already have an account? ",
                          style: TextStyle(
                            fontSize: textSize,
                            fontWeight: FontWeight.w400,
                            color: AppColors.textBlack,
                          ),
                        ),
                        TextButton(
                          onPressed: () {
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const LoginScreen(),
                              ),
                            );
                          },
                          child: Text(
                            "Login here",
                            style: TextStyle(
                              fontSize: textSize,
                              fontWeight: FontWeight.w700,
                              color: AppColors.textBlack,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
