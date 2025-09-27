import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_sales_application/app/controllers/auth_controller.dart';
import 'package:flutter_sales_application/app/controllers/betting_controller.dart';

class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    final authController = Get.find<AuthController>();
    final bettingController = Get.find<BettingController>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => _showLogoutDialog(context, authController),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // _buildUserInfoCard(context, authController),
          const SizedBox(height: 24),
          _buildBettingStatsCard(context, bettingController),
          const SizedBox(height: 24),
          _buildSettingsOptions(context),
          const SizedBox(height: 24),
          // _buildAppInfoCard(context),
        ],
      ),
    );
  }

  Widget _buildUserInfoCard(BuildContext context, AuthController authController) {
    return Obx(() {
final user = authController.userModel.value; 
      return Card(
        elevation: 4,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              // Avatar
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  color: Theme.of(context).primaryColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(40),
                ),
                child: const Icon(
                  Icons.person,
                  size: 40,
                  color: Colors.blue,
                ),
              ),
              const SizedBox(height: 16),

              // Name
              Text(
                user?.name ?? 'Guest User',
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),

              // Email
              Text(
                user?.email ?? 'Not logged in',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey[600],
                ),
              ),
              const SizedBox(height: 16),

              // Credits (mock value, replace if you have in userModel)
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: Theme.of(context).primaryColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.monetization_on,
                      color: Theme.of(context).primaryColor,
                      size: 20,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      '${authController.isLoggedIn ? 1000 : 0} credits',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context).primaryColor,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      );
    });
  }

  Widget _buildBettingStatsCard(
      BuildContext context, BettingController bettingController) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Betting Statistics',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Theme.of(context).textTheme.headlineSmall?.color,
              ),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildStatItem(
                  context,
                  'Total Bets',
                  Obx(() => Text(
                        '${bettingController.userBets.length}',
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      )),
                  Icons.sports_esports,
                  Colors.blue,
                ),
                _buildStatItem(
                  context,
                  'Win Rate',
                  Obx(() {
                    final resolved = bettingController.userBets
                        .where((bet) => bet.isResolved)
                        .toList();
                    final won =
                        resolved.where((bet) => bet.isSuccessful).length;
                    final winRate =
                        resolved.isNotEmpty ? (won / resolved.length) * 100 : 0;
                    return Text(
                      '${winRate.toStringAsFixed(1)}%',
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    );
                  }),
                  Icons.emoji_events,
                  Colors.green,
                ),
                _buildStatItem(
                  context,
                  'Total Won',
                  Obx(() {
                    final totalWon = bettingController.userBets
                        .where((bet) => bet.isResolved && bet.isSuccessful)
                        .fold<int>(0, (sum, bet) => sum + bet.creditsEarned);
                    return Text(
                      '$totalWon',
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    );
                  }),
                  Icons.monetization_on,
                  Colors.amber,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatItem(BuildContext context, String title, Widget value,
      IconData icon, Color color) {
    return Column(
      children: [
        Icon(icon, color: color, size: 24),
        const SizedBox(height: 4),
        value,
        const SizedBox(height: 2),
        Text(
          title,
          style: TextStyle(fontSize: 12, color: Colors.grey[600]),
        ),
      ],
    );
  }

  Widget _buildSettingsOptions(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Column(
        children: [
          _buildSettingsItem(
            context,
            'Dark Mode',
            Icons.dark_mode,
            Colors.purple,
            trailing: Obx(() => Switch(
                  value: false,
                  onChanged: (value) {},
                )),
          ),
          const Divider(height: 1),
          _buildSettingsItem(
            context,
            'Notifications',
            Icons.notifications,
            Colors.orange,
          ),
          const Divider(height: 1),
          _buildSettingsItem(
            context,
            'Privacy Policy',
            Icons.privacy_tip,
            Colors.blue,
          ),
          const Divider(height: 1),
          _buildSettingsItem(
            context,
            'Terms of Service',
            Icons.description,
            Colors.green,
          ),
          const Divider(height: 1),
          _buildSettingsItem(
            context,
            'Help & Support',
            Icons.help,
            Colors.red,
          ),
        ],
      ),
    );
  }

  Widget _buildSettingsItem(BuildContext context, String title, IconData icon,
      Color color, {Widget? trailing}) {
    return ListTile(
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, color: color, size: 20),
      ),
      title: Text(title),
      trailing: trailing ?? const Icon(Icons.chevron_right),
      onTap: trailing != null ? null : () {},
    );
  }

  Widget _buildAppInfoCard(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text('App Information',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            SizedBox(height: 16),
            _InfoRow(label: 'Version', value: '1.0.0'),
            SizedBox(height: 8),
            _InfoRow(label: 'Build', value: '100'),
            SizedBox(height: 8),
            _InfoRow(label: 'Platform', value: 'Flutter'),
          ],
        ),
      ),
    );
  }

  void _showLogoutDialog(BuildContext context, AuthController authController) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Logout'),
          content: const Text('Are you sure you want to logout?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                authController.logout();
              },
              child: const Text('Logout'),
            ),
          ],
        );
      },
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;

  const _InfoRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: TextStyle(fontSize: 14, color: Colors.grey[600])),
        Text(value,
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
      ],
    );
  }
}
