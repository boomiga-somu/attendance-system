import 'package:flutter/material.dart';
import '../core/app_colors.dart';

class SettingsPage extends StatelessWidget {
  final bool isStudent;

  const SettingsPage({
    super.key,
    required this.isStudent,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (isStudent) ...[
            _buildSettingsSection(
              'Profile',
              [
                _buildSettingItem(Icons.person_outline, 'Name: Boomiga S.'),
                _buildSettingItem(Icons.school_outlined, 'Section: S'),
                _buildSettingItem(Icons.badge_outlined, 'Roll No: 1'),
              ],
            ),
            const SizedBox(height: 24),
            _buildSettingsSection(
              'Permissions & Detection',
              [
                _buildSettingItem(Icons.camera_alt_outlined, 'Camera permission status', value: 'Granted'),
                _buildSettingItem(Icons.face_retouching_natural_outlined, 'Face detection status', value: 'Enabled'),
                _buildSettingItem(Icons.settings_voice_outlined, 'Attendance method', value: 'Camera-based'),
              ],
            ),
            const SizedBox(height: 24),
            _buildSettingsSection(
              'Preferences',
              [
                _buildSettingItem(Icons.date_range_outlined, 'Date & time format', value: 'Indian'),
                _buildSettingItem(Icons.color_lens_outlined, 'App theme settings'),
                _buildSettingItem(Icons.privacy_tip_outlined, 'Privacy & permissions'),
              ],
            ),
          ] else ...[
            _buildSettingsSection(
              'Teacher Profile',
              [
                _buildSettingItem(Icons.person_outline, 'Teacher: Jeffron Walter'),
                _buildSettingItem(Icons.subject_outlined, 'Subject & Section Config'),
              ],
            ),
            const SizedBox(height: 24),
            _buildSettingsSection(
              'Attendance Controls',
              [
                _buildSettingItem(Icons.camera_enhance_outlined, 'Camera & Face Detection Controls'),
                _buildSettingItem(Icons.rule_outlined, 'Attendance Rules'),
                _buildSettingItem(Icons.date_range_outlined, 'Date & time format', value: 'Indian'),
              ],
            ),
            const SizedBox(height: 24),
            _buildSettingsSection(
              'System',
              [
                _buildSettingItem(Icons.security_outlined, 'App permissions'),
                _buildSettingItem(Icons.analytics_outlined, 'System status', value: 'Optimal'),
              ],
            ),
          ],
          const SizedBox(height: 24),
          _buildSettingsSection(
            'Support',
            [
              _buildSettingItem(Icons.help_outline, 'Help & Support'),
              _buildSettingItem(Icons.info_outline, isStudent ? 'About app' : 'About EDU-VITA'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSettingsSection(String title, List<Widget> items) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.deepBlue)),
        const SizedBox(height: 12),
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
          ),
          child: Column(children: items),
        ),
      ],
    );
  }

  Widget _buildSettingItem(IconData icon, String title, {String? value}) {
    return ListTile(
      leading: Icon(icon, color: AppColors.deepBlue),
      title: Text(title),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (value != null) 
            Text(value, style: const TextStyle(color: AppColors.grey, fontSize: 13)),
          const SizedBox(width: 8),
          const Icon(Icons.arrow_forward_ios, size: 14, color: AppColors.grey),
        ],
      ),
    );
  }
}
