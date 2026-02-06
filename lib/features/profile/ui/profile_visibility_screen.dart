import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../services/settings_manager.dart';

class ProfileVisibilityScreen extends ConsumerStatefulWidget {
  const ProfileVisibilityScreen({super.key});

  @override
  ConsumerState<ProfileVisibilityScreen> createState() => _ProfileVisibilityScreenState();
}

class _ProfileVisibilityScreenState extends ConsumerState<ProfileVisibilityScreen> {
  late bool _privateProfile;
  late bool _searchPrivacy;

  @override
  void initState() {
    super.initState();
    final settings = ref.read(settingsManagerProvider);
    _privateProfile = settings.privateProfile;
    _searchPrivacy = settings.searchPrivacy;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Column(
          children: [
            /// TOP APP BAR
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back, color: Colors.white),
                    onPressed: () => context.pop(),
                  ),
                  const SizedBox(width: 8),
                  const Text(
                    "Profile visibility",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),

            /// CONTENT CONTAINER WITH ROUNDED TOP
            Expanded(
              child: Container(
                width: double.infinity,
                decoration: const BoxDecoration(
                  color: Color(0xFF191919),
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(28),
                    topRight: Radius.circular(28),
                  ),
                ),
                child: ListView(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
                  children: [
                    /// SUBTITLE
                    Text(
                      "Manage how your profile can be viewed on and off of Pinterest",
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.6),
                        fontSize: 14,
                        height: 1.4,
                      ),
                    ),

                    const SizedBox(height: 32),

                    // Private profile
                    _buildSwitchTile(
                      title: "Private profile",
                      subtitle: "Only people you approve can view your profile, Pins, boards, followers and following lists. Learn more",
                      value: _privateProfile,
                      onChanged: (val) {
                        setState(() => _privateProfile = val);
                        ref.read(settingsManagerProvider).setPrivateProfile(val);
                        HapticFeedback.lightImpact();
                      },
                    ),

                    const SizedBox(height: 24),

                    // Search privacy
                    _buildSwitchTile(
                      title: "Search privacy",
                      subtitle: "Hide your profile and boards from search engines (Ex. Google) Learn more",
                      value: _searchPrivacy,
                      onChanged: (val) {
                        setState(() => _searchPrivacy = val);
                        ref.read(settingsManagerProvider).setSearchPrivacy(val);
                        HapticFeedback.lightImpact();
                      },
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSwitchTile({
    required String title,
    required String subtitle,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  subtitle,
                  style: TextStyle(
                    color: const Color(0xFF8E8E8E),
                    fontSize: 14,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 16),
          Switch.adaptive(
            value: value,
            onChanged: onChanged,
            activeColor: Colors.white, // White thumb
            activeTrackColor: const Color(0xFF5B96F7), // Blue-ish track (Standard Pinterest active)
            inactiveTrackColor: Colors.grey.shade700,
          ),
        ],
      ),
    );
  }
}
