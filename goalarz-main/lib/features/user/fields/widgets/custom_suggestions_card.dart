import 'package:flutter/material.dart';

import '../../../../core/app_colors.dart';

class CustomSuggestionsCard extends StatelessWidget {
  const CustomSuggestionsCard({
    super.key,
    required this.imgPath,
    required this.club,
    required this.location,
    required this.price,
  });

  final String imgPath;
  final String club;
  final String location;
  final String price;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final double imageSize = size.width * 0.3;
    final double titleSize = (size.width * 0.045).clamp(16.0, 18.0);
    final double textSize = (size.width * 0.035).clamp(13.0, 15.0);

    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: AppColors.white,
        border: Border.all(color: AppColors.borderLight),
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 5,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.asset(
              imgPath,
              width: imageSize,
              height: imageSize * 0.9,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(width: 10),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  club,
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: titleSize,
                    color: AppColors.textBlack,
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(
                      Icons.location_on_outlined,
                      size: 16,
                      color: AppColors.textGrey,
                    ),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        location,
                        style: TextStyle(
                          fontSize: textSize,
                          fontWeight: FontWeight.w400,
                          color: AppColors.textGrey,
                        ),
                        softWrap: true,
                      ),
                    ),
                  ],
                ),
                const Divider(color: AppColors.borderLight, height: 14),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    RichText(
                      text: TextSpan(
                        text: "$price EGP ",
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          color: AppColors.secondary,
                        ),
                        children: const [
                          TextSpan(
                            text: "/ hour",
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              color: AppColors.textGrey,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Icon(
                      Icons.wb_sunny_outlined,
                      color: AppColors.textDark,
                      size: 20,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
