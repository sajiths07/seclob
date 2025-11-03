import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:seclob/views/login_screen.dart';
import '../main.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Provider.of<ThemeProvider>(context);
    final isDark = theme.isDark;

    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: isDark
          ? const Color(0xFF121212)
          : const Color(0xFFF5F5F5),
      body: Column(
        children: [
          SizedBox(height: screenHeight * 0.12),

          // === PROFILE CARD (Overlapping purple header) ===
          Transform.translate(
            offset: Offset(0, -screenHeight * 0.04),
            child: Container(
              width: screenWidth * 0.9,
              padding: EdgeInsets.all(screenWidth * 0.05),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF7B1FA2), Color(0xFF9C27B0)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF6A1B9A).withOpacity(0.3),
                    blurRadius: 15,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: screenWidth * 0.1,
                    backgroundColor: Colors.white,
                    child: CircleAvatar(
                      radius: screenWidth * 0.09,
                      backgroundImage: const AssetImage('assets/avatar.png'),
                      backgroundColor: Colors.grey.shade200,
                    ),
                  ),
                  SizedBox(width: screenWidth * 0.04),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'daniel',
                          style: GoogleFonts.poppins(
                            fontSize: screenWidth * 0.055,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                        SizedBox(height: 2),
                        Text(
                          'daniel03@gmail.com',
                          style: GoogleFonts.poppins(
                            fontSize: screenWidth * 0.036,
                            color: Colors.white.withOpacity(0.9),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          // === ACCOUNT TITLE ===
          Padding(
            padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.06),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Account',
                style: GoogleFonts.poppins(
                  fontSize: screenWidth * 0.065,
                  fontWeight: FontWeight.bold,
                  color: isDark ? Colors.white : Colors.black,
                ),
              ),
            ),
          ),

          SizedBox(height: screenHeight * 0.02),

          // === MENU LIST ===
          Expanded(
            child: ListView(
              padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.06),
              children: [
                _buildMenuItem(
                  icon: Icons.person_outline,
                  title: 'Profile',
                  isDark: isDark,
                  onTap: () {},
                  hasArrow: true,
                ),
                _buildMenuItem(
                  icon: isDark ? Icons.dark_mode : Icons.light_mode,
                  title: 'Darkmode',
                  isDark: isDark,
                  trailing: Switch(
                    value: isDark,
                    onChanged: (val) => theme.toggleTheme(),
                    activeColor: const Color(0xFF6A1B9A),
                    inactiveThumbColor: Colors.grey,
                    inactiveTrackColor: Colors.grey.shade400,
                  ),
                  hasArrow: false,
                ),
                _buildMenuItem(
                  icon: Icons.notifications_outlined,
                  title: 'Notification',
                  isDark: isDark,
                  trailing: Switch(
                    value: true,
                    onChanged: (val) {},
                    activeColor: const Color(0xFF6A1B9A),
                  ),
                  hasArrow: false,
                ),
                _buildMenuItem(
                  icon: Icons.account_balance,
                  title: 'Bank Account',
                  isDark: isDark,
                  onTap: () {},
                  hasArrow: true,
                ),
                _buildMenuItem(
                  icon: Icons.help_outline,
                  title: 'Help & Support',
                  isDark: isDark,
                  onTap: () {},
                  hasArrow: true,
                ),
                _buildMenuItem(
                  icon: Icons.policy_outlined,
                  title: 'Consumer policies',
                  isDark: isDark,
                  onTap: () {},
                  hasArrow: true,
                ),
                const SizedBox(height: 20),

                // === LOG OUT ===
                _buildMenuItem(
                  icon: Icons.logout,
                  title: 'Log out',
                  isDark: isDark,
                  onTap: () => _showLogoutPopup(context, isDark),
                  textColor: Colors.red,
                  iconColor: Colors.red,
                  hasArrow: false,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // === REUSABLE MENU ITEM ===
  Widget _buildMenuItem({
    required IconData icon,
    required String title,
    required bool isDark,
    VoidCallback? onTap,
    Widget? trailing,
    bool hasArrow = false,
    Color? textColor,
    Color? iconColor,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: ListTile(
        contentPadding: EdgeInsets.zero,
        leading: Icon(
          icon,
          color: iconColor ?? (isDark ? Colors.white70 : Colors.black87),
          size: 26,
        ),
        title: Text(
          title,
          style: GoogleFonts.poppins(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: textColor ?? (isDark ? Colors.white : Colors.black87),
          ),
        ),
        trailing:
            trailing ??
            (hasArrow
                ? Icon(
                    Icons.chevron_right,
                    color: isDark ? Colors.white70 : Colors.black54,
                  )
                : null),
        onTap: onTap,
      ),
    );
  }

  // === LOGOUT CONFIRMATION POPUP ===
  void _showLogoutPopup(BuildContext context, bool isDark) {
    showModalBottomSheet(
      context: context,
      backgroundColor: isDark ? const Color(0xFF1E1E1E) : Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 50,
                height: 4,
                margin: const EdgeInsets.only(bottom: 20),
                decoration: BoxDecoration(
                  color: Colors.grey.shade400,
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              const Icon(
                Icons.warning_amber_rounded,
                color: Colors.red,
                size: 50,
              ),
              const SizedBox(height: 15),
              Text(
                'Log out?',
                style: GoogleFonts.poppins(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: isDark ? Colors.white : Colors.black,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Are you sure you want to log out?',
                style: GoogleFonts.poppins(
                  fontSize: 15,
                  color: isDark ? Colors.white70 : Colors.black54,
                ),
              ),
              const SizedBox(height: 25),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        side: BorderSide(color: Colors.grey.shade400),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 14),
                      ),
                      onPressed: () => Navigator.pop(context),
                      child: Text(
                        'Cancel',
                        style: GoogleFonts.poppins(
                          color: isDark ? Colors.white : Colors.black87,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 14),
                      ),
                      onPressed: () {
                        Navigator.of(context).pushAndRemoveUntil(
                          MaterialPageRoute(
                            builder: (context) => const LoginScreen(),
                          ),
                          (route) => false, // Removes all previous routes
                        );
                      },
                      child: Text(
                        'Log out',
                        style: GoogleFonts.poppins(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
            ],
          ),
        );
      },
    );
  }
}
