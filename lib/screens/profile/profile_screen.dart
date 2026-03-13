// lib/screens/profile/profile_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../services/auth_service.dart';
import '../auth/start_screen.dart';
import 'edit_profile_screen.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  int _selectedIndex = 3;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F1117),
      body: SafeArea(
        child: Column(
          children: [
            // Title
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 18),
              child: Text(
                'profile',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),
            ),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 20),
                child: Column(
                  children: [
                    _buildProfileCard(),
                    const SizedBox(height: 16),
                    _buildSection(
                      title: 'My Cars',
                      items: [
                        _SectionItem(
                          icon: Icons.add,
                          iconBg: const Color(0xFF5B6BFF),
                          label: 'Add new car',
                          onTap: () {},
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    _buildSection(
                      title: 'Payment Methods',
                      items: [
                        _SectionItem(
                          icon: Icons.add,
                          iconBg: const Color(0xFF5B6BFF),
                          label: 'Add Payment Method',
                          onTap: () {},
                        ),
                        _SectionItem(
                          icon: Icons.tune_rounded,
                          iconBg: const Color(0xFF2A2D3E),
                          label: 'Manage Saved Cards',
                          onTap: () {},
                          showDivider: false,
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    _buildSection(
                      title: 'Booking History',
                      items: [
                        _SectionItem(
                          icon: Icons.history_rounded,
                          iconBg: const Color(0xFF2A2D3E),
                          label: 'View Past Booking',
                          onTap: () {},
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    _buildSection(
                      title: 'App Settings',
                      items: [
                        _SectionItem(
                          icon: Icons.settings_outlined,
                          iconBg: const Color(0xFF2A2D3E),
                          label: 'Preferences',
                          onTap: () {},
                        ),
                        _SectionItem(
                          icon: Icons.notifications_outlined,
                          iconBg: const Color(0xFF2A2D3E),
                          label: 'Notifications',
                          onTap: () {},
                          showDivider: false,
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    // Logout
                    GestureDetector(
                      onTap: () async {
                        final auth = context.read<AuthService>();
                        await auth.logout();
                        if (context.mounted) {
                          Navigator.of(context).pushAndRemoveUntil(
                            MaterialPageRoute(builder: (_) => const StartScreen()),
                            (route) => false,
                          );
                        }
                      },
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        decoration: BoxDecoration(
                          color: const Color(0xFF1E2132),
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: const Color(0xFF2A2D3E)),
                        ),
                        child: const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.logout_rounded,
                              color: Color(0xFFEF4444),
                              size: 20,
                            ),
                            SizedBox(width: 8),
                            Text(
                              'Log Out',
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFFEF4444),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  Widget _buildProfileCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF1E2132),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFF2A2D3E)),
      ),
      child: Column(
        children: [
          // Avatar
          Container(
            width: 72,
            height: 72,
            decoration: BoxDecoration(
              color: const Color(0xFF2A2D3E),
              shape: BoxShape.circle,
              border: Border.all(color: const Color(0xFF3A3D50), width: 2),
            ),
            child: const Icon(
              Icons.person_rounded,
              color: Color(0xFF8B90A8),
              size: 38,
            ),
          ),
          const SizedBox(height: 14),

          // Name
          const Text(
            'Amira Elmohndes',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 4),

          // Phone
          const Text(
            '+20 0987 834 888',
            style: TextStyle(
              fontSize: 13,
              color: Color(0xFF8B90A8),
            ),
          ),
          const SizedBox(height: 2),

          // Email
          const Text(
            'amira@gmail.com',
            style: TextStyle(
              fontSize: 13,
              color: Color(0xFF8B90A8),
            ),
          ),
          const SizedBox(height: 18),

          // Edit Profile button
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const EditProfilePage())),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF5B6BFF),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
                elevation: 0,
              ),
              child: const Text(
                'Edit Profile',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSection({
    required String title,
    required List<_SectionItem> items,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF1E2132),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFF2A2D3E)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 6),
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: Colors.white,
              ),
            ),
          ),
          ...items.map((item) => _buildSectionRow(item, items.last == item)),
        ],
      ),
    );
  }

  Widget _buildSectionRow(_SectionItem item, bool isLast) {
    return Column(
      children: [
        InkWell(
          onTap: item.onTap,
          borderRadius: BorderRadius.circular(16),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              children: [
                // Icon
                Container(
                  width: 34,
                  height: 34,
                  decoration: BoxDecoration(
                    color: item.iconBg,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(
                    item.icon,
                    color: item.iconBg == const Color(0xFF5B6BFF)
                        ? Colors.white
                        : const Color(0xFF8B90A8),
                    size: 18,
                  ),
                ),
                const SizedBox(width: 14),

                // Label
                Expanded(
                  child: Text(
                    item.label,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                      color: Colors.white,
                    ),
                  ),
                ),

                // Arrow
                const Icon(
                  Icons.arrow_forward_ios_rounded,
                  color: Color(0xFF8B90A8),
                  size: 14,
                ),
              ],
            ),
          ),
        ),
        if (!isLast && (item.showDivider ?? true))
          Divider(
            height: 1,
            color: const Color(0xFF2A2D3E),
            indent: 64,
            endIndent: 16,
          ),
      ],
    );
  }

  Widget _buildBottomNav() {
    final items = [
      {'icon': Icons.home_rounded, 'label': 'Home'},
      {'icon': Icons.location_on_outlined, 'label': 'Spots'},
      {'icon': Icons.map_outlined, 'label': 'Map'},
      {'icon': Icons.person_outline_rounded, 'label': 'Profile'},
    ];

    return Container(
      padding: EdgeInsets.only(
        left: 10,
        right: 10,
        top: 10,
        bottom: MediaQuery.of(context).padding.bottom + 8,
      ),
      decoration: const BoxDecoration(
        color: Color(0xFF1A1D27),
        border: Border(top: BorderSide(color: Color(0xFF2A2D3E))),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: List.generate(items.length, (index) {
          final isActive = _selectedIndex == index;
          return GestureDetector(
            onTap: () => setState(() => _selectedIndex = index),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: isActive
                    ? const Color(0xFF5B6BFF).withOpacity(0.15)
                    : Colors.transparent,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    items[index]['icon'] as IconData,
                    color: isActive
                        ? const Color(0xFF7C8BFF)
                        : const Color(0xFF8B90A8),
                    size: 22,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    items[index]['label'] as String,
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                      color: isActive
                          ? const Color(0xFF7C8BFF)
                          : const Color(0xFF8B90A8),
                    ),
                  ),
                ],
              ),
            ),
          );
        }),
      ),
    );
  }
}

class _SectionItem {
  final IconData icon;
  final Color iconBg;
  final String label;
  final VoidCallback onTap;
  final bool? showDivider;

  const _SectionItem({
    required this.icon,
    required this.iconBg,
    required this.label,
    required this.onTap,
    this.showDivider,
  });
}