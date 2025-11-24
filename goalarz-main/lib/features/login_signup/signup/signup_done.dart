import 'package:flutter/material.dart';
import '../../../core/app_colors.dart';
import '../../custom_widgets/custom_button.dart';
import '../../user/navigation/main_navigation_screen.dart';

class SignUpDone extends StatelessWidget {
  const SignUpDone({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final iconRadius = size.width * 0.15;
    final circleRadius = size.width * 0.25;
    final titleSize = (size.width * 0.08).clamp(24.0, 34.0);
    final textSize = (size.width * 0.045).clamp(14.0, 18.0);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: size.width * 0.08,
              vertical: size.height * 0.04,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CircleAvatar(
                  radius: circleRadius,
                  backgroundColor: AppColors.borderGreen.withOpacity(0.15),
                  child: CircleAvatar(
                    radius: iconRadius,
                    backgroundColor: AppColors.primary,
                    child: const Icon(
                      Icons.check,
                      color: AppColors.white,
                      size: 40,
                      weight: 50,
                    ),
                  ),
                ),
                SizedBox(height: size.height * 0.04),
                Text(
                  "You are all set!",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: titleSize,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textBlack,
                  ),
                ),
                SizedBox(height: size.height * 0.015),
                Text(
                  "Welcome to Goalarz!\nTime to get your kicks on the go!",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: textSize,
                    fontWeight: FontWeight.w400,
                    color: AppColors.textDark,
                    height: 1.4,
                  ),
                ),
                SizedBox(height: size.height * 0.08),
                CustomButton(
                  text: "Done",
                  onPressed: () {
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const MainNavigationScreen(),
                      ),
                          (route) => false,
                    );
                  },
                  height: size.height * 0.065,
                  fontSize: textSize,
                  color: AppColors.primary,
                  textColor: AppColors.textBlack,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
