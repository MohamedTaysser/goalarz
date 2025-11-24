import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:goalarz/features/user/notification/profile_screen.dart';
import 'package:goalarz/features/user/notification/report_issue_screen.dart';
import 'package:goalarz/features/user/notification/setting.dart';
import '../../core/app_colors.dart';

class DrawerWidget extends StatelessWidget {
  const DrawerWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      width: MediaQuery.of(context).size.width * 0.65,
      backgroundColor: AppColors.primary,
      child: Container(
        decoration: BoxDecoration(
          image: const DecorationImage(
            image: AssetImage("assets/images/Splash Screen.jpg"),
            fit: BoxFit.cover,
          ),
          // gradient: LinearGradient(
          //   colors: [AppColors.secondary, AppColors.primary],
          //   begin: Alignment.topRight,
          //   end: Alignment.bottomLeft,
          // ),
        ),
        child: Padding(
          padding: EdgeInsets.zero,
          child: ListView(
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 60.0, left: 20, right: 20),
                child: Column(
                  children: [
                    Image.asset("assets/images/logoG.png", width: 150),
                    const SizedBox(height: 50),

                    const CircleAvatar(
                      backgroundImage: AssetImage("assets/images/player.jpg"),
                      radius: 60,
                    ),
                    const SizedBox(height: 5),
                    const Text(
                      "ElZoz1281",
                      style: TextStyle(
                        color: AppColors.white,
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 5),
                    GestureDetector(
                      onTap: () {
                        SystemSound.play(SystemSoundType.click);
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const MyProfileScreen(),
                          ),
                        );
                      },
                      child: Text(
                        "View Profile",
                        style:
                        TextStyle(color: AppColors.white.withOpacity(.8)),
                      ),
                    ),
                    const SizedBox(height: 40),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(left: 40.0),

                          child:
                          //1
                          GestureDetector(
                            onTap: () {
                              SystemSound.play(SystemSoundType.click);
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                  const ReportIssueScreen(),
                                ),
                              );
                            },
                            child: const Row(
                              children: [
                                Icon(
                                  Icons.build,
                                  size: 20,
                                  color: AppColors.white,
                                ),
                                SizedBox(width: 12),
                                Text(
                                  "Report Issue",
                                  style: TextStyle(
                                    color: AppColors.white,
                                    fontSize: 16,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 30),
                        Padding(
                          padding: const EdgeInsets.only(left: 40.0),
                          //2
                          child: GestureDetector(
                            onTap: () {
                              SystemSound.play(SystemSoundType.click);
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => const Setting(),
                                ),
                              );
                            },
                            child: const Row(
                              children: [
                                Icon(
                                  Icons.settings,
                                  color: AppColors.white,
                                  size: 20,
                                ),
                                SizedBox(width: 12),
                                Text(
                                  "Setting",
                                  style: TextStyle(
                                    color: AppColors.white,
                                    fontSize: 16,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
