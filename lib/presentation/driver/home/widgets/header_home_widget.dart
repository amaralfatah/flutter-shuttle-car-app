import 'package:flutter/material.dart';
import 'package:shuttle_car/core/constants/colors.dart';
import 'package:shuttle_car/core/constants/text_styles.dart';

import '../../../../core/constants/variables.dart';

class HeaderHomeWidget extends StatelessWidget {
  final String name;
  final String? avatarPath;

  const HeaderHomeWidget({
    super.key,
    required this.name,
    required this.avatarPath,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(
        left: 24,
        right: 24,
        top: 70,
        bottom: 36,
      ),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppColors.darkPrimary,
            AppColors.primary,
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(16),
          bottomRight: Radius.circular(16),
        ),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 26.5,
            backgroundImage: avatarPath != null
                ? NetworkImage('${Variables.baseUrl}${avatarPath!}')
                : const AssetImage('assets/images/profile.jpeg')
                    as ImageProvider,
          ),
          const SizedBox(width: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Selamat Datang',
                style: AppTextStyles.subtitle.copyWith(
                  color: AppColors.white,
                ),
              ),
              Text(
                name,
                style: AppTextStyles.name.copyWith(
                  color: AppColors.white,
                ),
              ),
            ],
          ),
          const Spacer(),
          Stack(
            children: [
              IconButton(
                onPressed: () {},
                icon: const Icon(
                  Icons.notifications,
                  color: AppColors.white,
                  size: 24,
                ),
              ),
              Positioned(
                top: 16,
                left: 16,
                child: Icon(
                  Icons.circle,
                  size: 8,
                  color: Colors.amber[700],
                ),
              )
            ],
          ),
        ],
      ),
    );
  }
}
