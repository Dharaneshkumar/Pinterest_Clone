import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/services/auth_service.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? AppTheme.pitchBlack : Colors.white,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.chevron_left, size: 32),
          onPressed: () => context.pop(),
        ),
        title: const Text('Your account'),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: ListView(
        children: [
          _buildProfileHeader(context, ref),
          const SizedBox(height: 24),
          _buildSectionHeader('Settings'),
          _buildSettingItem('Account management', onTap: () {
            HapticFeedback.lightImpact();
            context.push('/settings/account-management');
          }),
          _buildSettingItem('Profile visibility', onTap: () {
            HapticFeedback.lightImpact();
            context.push('/settings/profile-visibility');
          }),
          _buildSettingItem('Refine your recommendations', onTap: () {
            HapticFeedback.lightImpact();
            context.push('/refine');
          }),
          _buildSettingItem('Claimed external accounts', onTap: () {
            HapticFeedback.lightImpact();
            context.push('/settings/claimed-accounts');
          }),
          _buildSettingItem('Social permissions', onTap: () {
            HapticFeedback.lightImpact();
            context.push('/settings/social-permissions');
          }),
          _buildSettingItem('Notifications', onTap: () {
            HapticFeedback.lightImpact();
            context.push('/settings/notifications');
          }),
          _buildSettingItem('Privacy and data', onTap: () {
            HapticFeedback.lightImpact();
            context.push('/settings/privacy-and-data');
          }),
          _buildSettingItem('Reports and violations center', onTap: () {
            HapticFeedback.lightImpact();
            context.push('/settings/reports-and-violations');
          }),
          const SizedBox(height: 24),
          _buildSectionHeader('Login'),
          _buildSettingItem('Add account', onTap: () {
            HapticFeedback.lightImpact();
            context.push('/settings/add-account');
          }),
          _buildSettingItem('Security', onTap: () {
            HapticFeedback.lightImpact();
            context.push('/settings/security');
          }),
          _buildSettingItem(
            'Log out', 
            hasChevron: false, 
            textColor: Colors.white,
            onTap: () async {
              try {
                // Sign out from local AuthService
                final authService = ref.read(authServiceProvider);
                await authService.signOut();
                
                if (context.mounted) {
                  context.go('/welcome');
                }
              } catch (e) {
                debugPrint('Error during sign out: $e');
                // Fallback: still sign out locally
                final authService = ref.read(authServiceProvider).signOut();
                if (context.mounted) {
                  context.go('/welcome');
                }
              }
            },
          ),
          const SizedBox(height: 24),
          _buildSectionHeader('Support'),
          _buildSettingItem('Help center', onTap: () async {
             HapticFeedback.lightImpact();
             final Uri url = Uri.parse("https://help.pinterest.com/");
             await launchUrl(url);
          }),
          _buildSettingItem('Terms of service', onTap: () async {
             HapticFeedback.lightImpact();
             final Uri url = Uri.parse("https://policy.pinterest.com/en/terms-of-service");
             await launchUrl(url);
          }),
          _buildSettingItem('Privacy policy', onTap: () async {
             HapticFeedback.lightImpact();
             final Uri url = Uri.parse("https://policy.pinterest.com/en/privacy-policy");
             await launchUrl(url);
          }),
          const SizedBox(height: 24),
          
          _buildSettingItem('About', onTap: () {
            HapticFeedback.lightImpact();
            context.push('/settings/about');
          }),
          const SizedBox(height: 40),
        ],
      ),
    );
  }

  Widget _buildProfileHeader(BuildContext context, WidgetRef ref) {
    final user = ref.watch(authServiceProvider).currentUser;
    final name = (user?.firstName != null) ? '${user!.firstName} ${user.lastName ?? ""}'.trim() : 'User';
    final initials = user?.initials ?? 'U';

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: InkWell(
        onTap: () {
          HapticFeedback.lightImpact();
          context.push('/profile/view');
        },
        child: Row(
          children: [
            CircleAvatar(
              radius: 30,
              backgroundColor: AppTheme.pinterestRed,
              backgroundImage: user?.imageUrl != null ? NetworkImage(user!.imageUrl!) : null,
              child: user?.imageUrl == null 
                  ? Text(initials, style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold))
                  : null,
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const Text(
                    'View profile',
                    style: TextStyle(color: AppTheme.darkGray, fontSize: 14),
                  ),
                ],
              ),
            ),
            const Icon(Icons.chevron_right, color: AppTheme.darkGray),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      child: Text(
        title,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Widget _buildSettingItem(String title, {bool hasChevron = true, Color? textColor, VoidCallback? onTap}) {
    return ListTile(
      title: Text(
        title,
        style: TextStyle(
          color: textColor ?? Colors.white,
          fontSize: 16,
          fontWeight: FontWeight.w500,
        ),
      ),
      trailing: hasChevron ? const Icon(Icons.chevron_right, color: Colors.white, size: 20) : null,
      onTap: onTap ?? () {},
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 0),
      visualDensity: VisualDensity.compact,
    );
  }
}
