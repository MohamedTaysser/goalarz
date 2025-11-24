import 'package:flutter/material.dart';
import 'package:goalarz/features/custom_widgets/navigation_owner.dart';
import '../../../core/app_colors.dart';
import '../../custom_widgets/custom_button.dart';
import '../../custom_widgets/custom_text_form_field.dart';
import '../../user/navigation/main_navigation_screen.dart';
import '../reset_pass/reset_password_screen.dart';
import '../signup/signup_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController usernameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  String _userType = "user";

  @override
  void dispose() {
    usernameController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isTablet = size.width > 600;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final verticalSpace = constraints.maxHeight * 0.03;
            return SingleChildScrollView(
              padding: EdgeInsets.symmetric(
                horizontal: isTablet ? 60 : 20,
                vertical: 20,
              ),
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: IntrinsicHeight(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      SizedBox(height: verticalSpace * 2),
                      Text(
                        "Login",
                        style: TextStyle(
                          fontSize: isTablet ? 56 : 42,
                          fontWeight: FontWeight.w700,
                          color: AppColors.textBlack,
                        ),
                      ),
                      SizedBox(height: verticalSpace * 2),
                      CustomTextFormField(
                        keyboardType: TextInputType.text,
                        textEditingController: usernameController,
                        hintText: "Username",
                      ),
                      SizedBox(height: verticalSpace),
                      CustomTextFormField(
                        keyboardType: TextInputType.visiblePassword,
                        textEditingController: passwordController,
                        hintText: "Password",
                      ),
                      SizedBox(height: verticalSpace),
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 8),
                          child: Text(
                            "Select User Type:",
                            style: TextStyle(
                              fontSize: isTablet ? 20 : 16,
                              fontWeight: FontWeight.w600,
                              color: AppColors.textBlack,
                            ),
                          ),
                        ),
                      ),
                      Row(
                        children: [
                          Expanded(
                            child: RadioListTile<String>(
                              title: Text(
                                "User",
                                style: TextStyle(
                                  fontSize: isTablet ? 18 : 14,
                                  color: AppColors.textBlack,
                                ),
                              ),
                              value: "user",
                              groupValue: _userType,
                              activeColor: AppColors.primary,
                              onChanged: (value) =>
                                  setState(() => _userType = value!),
                            ),
                          ),
                          Expanded(
                            child: RadioListTile<String>(
                              title: Text(
                                "Admin",
                                style: TextStyle(
                                  fontSize: isTablet ? 18 : 14,
                                  color: AppColors.textBlack,
                                ),
                              ),
                              value: "admin",
                              groupValue: _userType,
                              activeColor: AppColors.primary,
                              onChanged: (value) =>
                                  setState(() => _userType = value!),
                            ),
                          ),
                        ],
                      ),
                      Align(
                        alignment: Alignment.centerRight,
                        child: TextButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                const ResetPasswordScreen(),
                              ),
                            );
                          },
                          child: Text(
                            "Forgot Password?",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                              color: AppColors.textBlack,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: verticalSpace * 1.5),
                      CustomButton(
                        text: "Login",
                        onPressed: () {
                          if (_userType == "admin") {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const NavigationOwner(),
                              ),
                            );
                          } else {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                const MainNavigationScreen(),
                              ),
                            );
                          }
                        },
                        height: isTablet ? 70 : size.height * 0.065,
                        fontSize: isTablet ? 22 : 18,
                        color: AppColors.primary,
                        textColor: AppColors.textBlack,
                      ),

                      SizedBox(height: verticalSpace * 2),
                      Wrap(
                        alignment: WrapAlignment.center,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          Text(
                            "Don’t have an account? ",
                            style: TextStyle(
                              fontSize: isTablet ? 18 : 16,
                              fontWeight: FontWeight.w400,
                              color: AppColors.textBlack,
                            ),
                          ),
                          TextButton(
                            onPressed: () {
                              Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => const SignupScreen(),
                                ),
                              );
                            },
                            child: Text(
                              "Sign up here",
                              style: TextStyle(
                                fontSize: isTablet ? 18 : 16,
                                fontWeight: FontWeight.w700,
                                color: AppColors.textBlack,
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
          },
        ),
      ),
    );
  }
}
