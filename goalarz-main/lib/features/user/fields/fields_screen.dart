import 'package:flutter/material.dart';
import '../../../core/app_colors.dart';
import 'widgets/custom_card.dart';
import 'widgets/custom_suggestions_card.dart';
import '../playground/playground_available_screen.dart';

class FieldsScreen extends StatelessWidget {
  const FieldsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final double width = constraints.maxWidth;
            final double height = constraints.maxHeight;

            final double titleSize = (width * 0.06).clamp(18.0, 26.0);
            final double spacing = height * 0.02;
            final double horizontalPadding = width * 0.04;

            return Padding(
              padding: EdgeInsets.symmetric(
                horizontal: horizontalPadding,
                vertical: spacing,
              ),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Near You",
                      style: TextStyle(
                        fontSize: titleSize,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textBlack,
                      ),
                    ),
                    SizedBox(height: spacing),

                    SizedBox(
                      height: height * 0.58,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        itemCount: 5,
                        separatorBuilder: (context, index) =>
                            SizedBox(width: width * 0.035),
                        itemBuilder: (context, index) => InkWell(
                          borderRadius: BorderRadius.circular(16),
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) =>
                                const PlaygroundAvailableScreen(),
                              ),
                            );
                          },
                          child: const CustomCard(
                            imgPath: 'assets/images/elnasr.png',
                            club: 'El Nasr Sporting Club',
                            location: '5 Al-Montazah Road, Smouha District',
                            side: '5-a-side',
                            price: '300',
                          ),
                        ),
                      ),
                    ),

                    SizedBox(height: spacing * 1.5),

                    // 🔹 Our Suggestions Title
                    Text(
                      "Our Suggestions",
                      style: TextStyle(
                        fontSize: titleSize,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textBlack,
                      ),
                    ),
                    SizedBox(height: spacing),

                    ListView.separated(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: 7,
                      separatorBuilder: (context, index) =>
                          SizedBox(height: spacing * 0.8),
                      itemBuilder: (context, index) => InkWell(
                        borderRadius: BorderRadius.circular(12),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                              const PlaygroundAvailableScreen(),
                            ),
                          );
                        },
                        child: const CustomSuggestionsCard(
                          imgPath: 'assets/images/elnasr.png',
                          club: 'El Nasr Sporting Club',
                          location: 'Smouha',
                          price: '300',
                        ),
                      ),
                    ),
                    SizedBox(height: spacing),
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
