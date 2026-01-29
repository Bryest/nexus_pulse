import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  // Simulating Local Persistence State
  bool _notificationsEnabled = true;
  bool _dailySummary = false;
  bool _biometricEnabled = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Preferences')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          _buildSectionHeader('NOTIFICATIONS'),
          _buildSettingsTile(
            icon: FontAwesomeIcons.bell,
            title: 'Critical Alerts',
            subtitle: 'Server outages & high priority events',
            value: _notificationsEnabled,
            onChanged: (val) => setState(() => _notificationsEnabled = val),
          ),
          _buildSettingsTile(
            icon: FontAwesomeIcons.fileLines,
            title: 'Daily Summary',
            subtitle: 'Receive a digest at 8:00 AM',
            value: _dailySummary,
            onChanged: (val) => setState(() => _dailySummary = val),
          ),

          const SizedBox(height: 30),
          _buildSectionHeader('SECURITY'),
          _buildSettingsTile(
            icon: FontAwesomeIcons.fingerprint,
            title: 'Biometric Login',
            subtitle: 'Use FaceID to access reports',
            value: _biometricEnabled,
            onChanged: (val) {
              // Showing the "Native" capability
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Requesting IOS Native Auth...')),
              );
              setState(() => _biometricEnabled = val);
            },
            isHighlight: true,
          ),

          const SizedBox(height: 30),
          _buildSectionHeader('APP INFO'),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.glassBorder),
            ),
            child: Row(
              children: [
                const Icon(
                  FontAwesomeIcons.circleInfo,
                  color: AppColors.textSecondary,
                  size: 20,
                ),
                const SizedBox(width: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Nexus Pulse v2.1.0 (Native Build)',
                      style: TextStyle(color: AppColors.textPrimary),
                    ),
                    Text(
                      'Build 4502 • Production',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppColors.textSecondary,
                      ),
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

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12, left: 4),
      child: Text(
        title,
        style: const TextStyle(
          color: AppColors.secondary,
          fontWeight: FontWeight.bold,
          fontSize: 12,
          letterSpacing: 1.2,
        ),
      ),
    );
  }

  Widget _buildSettingsTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required bool value,
    required Function(bool) onChanged,
    bool isHighlight = false,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: isHighlight
            ? Border.all(color: AppColors.primary.withOpacity(0.5))
            : Border.all(color: Colors.transparent),
        boxShadow: isHighlight
            ? [
                BoxShadow(
                  color: AppColors.primary.withOpacity(0.1),
                  blurRadius: 10,
                ),
              ]
            : [],
      ),
      child: SwitchListTile(
        activeColor: AppColors.primary,
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        secondary: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: AppColors.background,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(
            icon,
            color: isHighlight ? AppColors.primary : AppColors.textSecondary,
            size: 20,
          ),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
        subtitle: Text(
          subtitle,
          style: const TextStyle(color: AppColors.textSecondary, fontSize: 13),
        ),
        value: value,
        onChanged: onChanged,
      ),
    );
  }
}
