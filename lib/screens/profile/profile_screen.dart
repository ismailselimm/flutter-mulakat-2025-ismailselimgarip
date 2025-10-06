import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../models/user_model.dart';
import '../../services/firebase_service.dart';
import 'widgets/profile_header.dart';
import 'widgets/stats_row.dart';
import 'widgets/menu_item.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeIn),
    );

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.3),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final firebaseService = FirebaseService();

    return Scaffold(
      backgroundColor: AppColors.background,
      body: StreamBuilder<UserModel?>(
        stream: firebaseService.getUserStream(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          final user = snapshot.data;
          final name = user?.name ?? 'Ahmet';
          final email = 'ahmet@gmail.com';
          final profileUrl = user?.profilePicUrl ?? '';

          return SingleChildScrollView(
            child: Column(
              children: [
                // Header
                FadeTransition(
                  opacity: _fadeAnimation,
                  child: ProfileHeader(
                    name: name,
                    email: email,
                    profileImageUrl: profileUrl,
                  ),
                ),

                // Stats Row
                SlideTransition(
                  position: _slideAnimation,
                  child: FadeTransition(
                    opacity: _fadeAnimation,
                    child: const StatsRow(),
                  ),
                ),

                // Menu Items
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Settings',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 16),

                      // Menu Items with staggered animation
                      _buildAnimatedMenuItem(
                        delay: 100,
                        icon: Icons.person_outline,
                        title: 'Personal Information',
                        subtitle: 'Update your details',
                        onTap: () {},
                      ),

                      _buildAnimatedMenuItem(
                        delay: 200,
                        icon: Icons.credit_card,
                        title: 'Payment Methods',
                        subtitle: 'Manage your cards',
                        onTap: () {},
                      ),

                      _buildAnimatedMenuItem(
                        delay: 300,
                        icon: Icons.notifications_outlined,
                        title: 'Notifications',
                        subtitle: 'Configure alerts',
                        onTap: () {},
                      ),

                      _buildAnimatedMenuItem(
                        delay: 400,
                        icon: Icons.security,
                        title: 'Security & Privacy',
                        subtitle: 'Manage your security',
                        onTap: () {},
                      ),

                      _buildAnimatedMenuItem(
                        delay: 500,
                        icon: Icons.help_outline,
                        title: 'Help & Support',
                        subtitle: 'Get assistance',
                        onTap: () {},
                      ),

                      _buildAnimatedMenuItem(
                        delay: 600,
                        icon: Icons.info_outline,
                        title: 'About',
                        subtitle: 'Version 1.0.0',
                        onTap: () {},
                      ),

                      const SizedBox(height: 20),

                      // Logout Button
                      _buildAnimatedMenuItem(
                        delay: 700,
                        icon: Icons.logout,
                        title: 'Logout',
                        iconColor: AppColors.error,
                        onTap: () {
                          _showLogoutDialog(context);
                        },
                      ),

                      const SizedBox(height: 40),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildAnimatedMenuItem({
    required int delay,
    required IconData icon,
    required String title,
    String? subtitle,
    required VoidCallback onTap,
    Color? iconColor,
  }) {
    return FutureBuilder(
      future: Future.delayed(Duration(milliseconds: delay)),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.done) {
          return SlideTransition(
            position: _slideAnimation,
            child: FadeTransition(
              opacity: _fadeAnimation,
              child: MenuItem(
                icon: icon,
                title: title,
                subtitle: subtitle,
                onTap: onTap,
                iconColor: iconColor,
              ),
            ),
          );
        }
        return const SizedBox.shrink();
      },
    );
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text('Logout'),
        content: const Text('Are you sure you want to logout?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Logged out successfully!'),
                  backgroundColor: AppColors.success,
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.error,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: const Text('Logout'),
          ),
        ],
      ),
    );
  }
}
