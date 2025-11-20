import 'package:flutter/material.dart';
import '../../../style/cus_textstyle.dart';
import '../../../widget/appbar/parcel_appbar.dart';

class Settings extends StatelessWidget {
  const Settings({super.key});

  Widget _buildSettingItem({
    required BuildContext context,
    required String title,
    required String subtitle,
    required IconData icon,
    Color? iconColor,
    Color? backgroundColor,
    VoidCallback? onTap,
    bool showDivider = true,
    bool showArrow = true,
    Widget? trailing,
  }) {
    // // Calculate responsive sizes
    // final iconContainerSize = context.width * 0.12; // 12% of screen width
    // final iconSize = 12 * 0.8; // 80% of base icon size
    // final titleSize = context.responsiveTextSize + 2;
    // final subtitleSize = context.responsiveTextSize - 2;
    // final itemHeight = context.itemHeight;
    // final padding = context.responsivePadding;

    return Column(
      children: [
        SizedBox(
          height: 80,
          child: ListTile(
            contentPadding: EdgeInsets.symmetric(horizontal: 15, vertical: 8),
            leading: Container(
              width: 35,
              height: 35,
              decoration: BoxDecoration(
                color: backgroundColor ?? const Color(0xFFF5F5F5),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: iconColor ?? Colors.black87, size: 18),
            ),
            title: Text(
              title,
              style: Custom_Textstyle.bodyXSmall(
                color: Colors.black,
                fontWeight: FontWeight.w500,
              ),
            ),
            subtitle: Text(
              subtitle,
              style: Custom_Textstyle.labelMedium(
                color: const Color(0xFF8B8B8B),
                fontWeight: FontWeight.w400,
              ),
            ),
            trailing: showArrow
                ? Icon(
                    Icons.arrow_forward_ios,
                    size: 15,
                    color: const Color(0xFF8B8B8B),
                  )
                : trailing,
            onTap: onTap,
          ),
        ),
        if (showDivider)
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 10),
            child: const Divider(
              height: 1,
              thickness: 1,
              color: Color(0xFFF0F0F0),
            ),
          ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: ParcelAppbar(
        title: 'Settings',
        leadingIcon: (Icons.arrow_back_ios_new),
        onLeadingPressed: () {
          Navigator.pushReplacementNamed(context, '/mainscreen');
        },
      ),
      body: ListView(
        children: [
          const SizedBox(height: 8),
          // _buildSettingItem(
          //   context: context,
          //   title: 'Personal Data',
          //   subtitle: 'Make changes to your personal data',
          //   icon: Icons.person_outline,
          //   iconColor: const Color(0xFF4A80F0),
          //   backgroundColor: const Color(0xFFE9EFFF),
          //   onTap: () => context.go(AppRoutes.personaldetails),
          // ),
          _buildSettingItem(
            context: context,
            title: 'Notifications',
            subtitle: 'Manage your notifications',
            icon: Icons.notifications_none,
            iconColor: const Color(0xFFFF9F43),
            backgroundColor: const Color(0xFFFFF4E5),
            onTap: () {},
          ),
          _buildSettingItem(
            context: context,
            title: 'Help Center',
            subtitle: 'Get help with any issues',
            icon: Icons.help_outline,
            iconColor: const Color(0xFF4CD964),
            backgroundColor: const Color(0xFFE5F9E7),
            onTap: () {},
          ),
          _buildSettingItem(
            context: context,
            title: 'Payment Methods',
            subtitle: 'Add or remove payment methods',
            icon: Icons.credit_card,
            iconColor: const Color(0xFF9B51E0),
            backgroundColor: const Color(0xFFF3E5FF),
            onTap: () {},
          ),

          const SizedBox(height: 24),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 10, vertical: 8),
            child: Text(
              'More',
              style: Custom_Textstyle.bodyMedium(
                color: Colors.black,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          _buildSettingItem(
            context: context,
            title: 'Privacy Policy',
            subtitle: 'Read our privacy policy',
            icon: Icons.lock_outline,
            iconColor: const Color(0xFF8B8B8B),
            backgroundColor: const Color(0xFFF5F5F5),
            onTap: () {},
          ),
          _buildSettingItem(
            context: context,
            title: 'Terms of Service',
            subtitle: 'Read our terms of service',
            icon: Icons.description_outlined,
            iconColor: const Color(0xFF8B8B8B),
            backgroundColor: const Color(0xFFF5F5F5),
            onTap: () {},
          ),
          _buildSettingItem(
            context: context,
            title: 'Log Out',
            subtitle: 'Sign out from your account',
            icon: Icons.logout,
            iconColor: const Color(0xFFFF3B30),
            backgroundColor: const Color(0xFFFFE5E5),
            onTap: () {
              _showLogoutDialog(context);
            },
            showArrow: false,
            trailing: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: const Color(0xFFFFE5E5),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Text(
                'Log Out',
                style: TextStyle(
                  color: Color(0xFFFF3B30),
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  fontFamily: "Inter",
                ),
              ),
            ),
          ),
          const SizedBox(height: 32),
        ],
      ),
    );
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: Container(
            padding: EdgeInsets.all(10), // 5% of screen width
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(height: 30),
                Text(
                  'Log Out',
                  style: Custom_Textstyle.bodyMedium(
                    color: Colors.black,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: 10),
                Text(
                  'Are you sure you want to log out?',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 12, fontFamily: "Inter"),
                ),
                SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: Text(
                        'Cancel',
                        style: Custom_Textstyle.bodyXSmall(
                          color: Colors.grey,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                    TextButton(
                      onPressed: () {
                        Navigator.pop(context);
                        Navigator.pushNamed(context, '/login');
                      },
                      style: TextButton.styleFrom(
                        backgroundColor: const Color(0xFFFF3B30),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: Text(
                        'Log Out',
                        style: Custom_Textstyle.bodyXSmall(
                          color: Colors.white,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 20),
              ],
            ),
          ),
        );
      },
    );
  }
}
