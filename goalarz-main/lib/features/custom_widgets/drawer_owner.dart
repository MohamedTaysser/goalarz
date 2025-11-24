import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:goalarz/features/owner/profile/profile_owner.dart';
import 'package:goalarz/features/owner/setting/setting_screen.dart';
import '../../core/app_colors.dart';

class DrawerOwner extends StatelessWidget {
  const DrawerOwner({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      width: MediaQuery.of(context).size.width * 0.65,
      backgroundColor: AppColors.primary,
      child: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/images/Splash Screen.jpg"),
            fit: BoxFit.cover,
          ),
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
                    const SizedBox(height: 100),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(left: 40.0),
                          child: GestureDetector(
                            onTap: () {
                              SystemSound.play(SystemSoundType.click);
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => const ProfileOwner(),
                                ),
                              );
                            },
                            child: const Row(
                              children: [
                                Icon(Icons.person,
                                    size: 20, color: AppColors.white),
                                SizedBox(width: 12),
                                Text(
                                  "View Profile",
                                  style: TextStyle(
                                      color: AppColors.white, fontSize: 16),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 30),
                        Padding(
                          padding: const EdgeInsets.only(left: 40.0),
                          child: GestureDetector(
                            onTap: () {
                              SystemSound.play(SystemSoundType.click);
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                  const SettingOwnerScreen(),
                                ),
                              );
                            },
                            child: const Row(
                              children: [
                                Icon(Icons.settings,
                                    color: AppColors.white, size: 20),
                                SizedBox(width: 12),
                                Text(
                                  "Setting",
                                  style: TextStyle(
                                      color: AppColors.white, fontSize: 16),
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
