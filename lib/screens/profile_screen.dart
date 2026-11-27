
import 'package:flutter/material.dart';
import '../core/constants/app_colors.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(
          horizontal: 24,
          vertical: 32,
        ),
        child: Column(
          children: [
            // Profile Image
            SizedBox(
              width: 132,
              height: 132,
              child: ClipOval(
                child: Image.asset(
                  'assets/images/profile.png',
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return const Icon(
                      Icons.person,
                      size: 65,
                    );
                  },
                ),
              ),
            ),

            const SizedBox(height: 16),

            // Name
            const Text(
              'Sara Ahmed',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: AppColors.blackText,
              ),
            ),

            const SizedBox(height: 6),

            // Email
            const Text(
              'sara@example.com',
              style: TextStyle(
                fontSize: 15,
                color: AppColors.secondaryText,
              ),
            ),

            const SizedBox(height: 32),

            // My Favorites
            Material(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(16),
              child: ListTile(
                leading: const Icon(
                  Icons.star_rounded,
                  color: Color(0xFFFFC107),
                ),
                title: const Text(
                  'My Favorites',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                    color: AppColors.blackText,
                  ),
                ),
                trailing: const Icon(
                  Icons.arrow_forward_ios,
                  size: 16,
                  color: AppColors.secondaryText,
                ),
                onTap: () {},
              ),
            ),

            const SizedBox(height: 14),

            // About App
            Material(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(16),
              child: ListTile(
                leading: const Icon(
                  Icons.info_rounded,
                  color: Colors.blue,
                ),
                title: const Text(
                  'About App',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                    color: AppColors.blackText,
                  ),
                ),
                trailing: const Icon(
                  Icons.arrow_forward_ios,
                  size: 16,
                  color: AppColors.secondaryText,
                ),
                onTap: () {},
              ),
            ),

            const SizedBox(height: 14),

            // Settings
            Material(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(16),
              child: ListTile(
                leading: const Icon(
                  Icons.settings_rounded,
                  color: Colors.blue,
                ),
                title: const Text(
                  'Settings',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                    color: AppColors.blackText,
                  ),
                ),
                trailing: const Icon(
                  Icons.arrow_forward_ios,
                  size: 16,
                  color: AppColors.secondaryText,
                ),
                onTap: () {},
              ),
            ),

            const SizedBox(height: 14),

            // Log Out
            Material(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(16),
              child: ListTile(
                leading: const Icon(
                  Icons.logout_rounded,
                  color: Colors.red,
                ),
                title: const Text(
                  'Log Out',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                    color: Colors.red,
                  ),
                ),
                trailing: const Icon(
                  Icons.arrow_forward_ios,
                  size: 16,
                  color: AppColors.secondaryText,
                ),
                onTap: () {},
              ),
            ),
          ],
        ),
      ),
    );
  }
}
