import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../services/settings_manager.dart';

class SocialPermissionsScreen extends ConsumerStatefulWidget {
  const SocialPermissionsScreen({super.key});

  @override
  ConsumerState<SocialPermissionsScreen> createState() => _SocialPermissionsScreenState();
}

class _SocialPermissionsScreenState extends ConsumerState<SocialPermissionsScreen> {
  // Switch states
  late bool _allowComments;
  late bool _filterMyComments;
  late bool _filterOthersComments;
  late bool _showSimilarProducts;
  late bool _videoPinDownloads;
  late bool _autoplayVideos;

  @override
  void initState() {
    super.initState();
    final settings = ref.read(settingsManagerProvider);
    _allowComments = settings.allowComments;
    _filterMyComments = settings.filterMyComments;
    _filterOthersComments = settings.filterOthersComments;
    _showSimilarProducts = settings.showSimilarProducts;
    _videoPinDownloads = settings.videoPinDownloads;
    _autoplayVideos = settings.autoplayVideos;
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
                    "Social permissions",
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
                    /// DESCRIPTION
                    Text(
                      "Choose how others can interact with you on Pinterest and find Pins you've interacted with in the past",
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.6),
                        fontSize: 14,
                        height: 1.4,
                      ),
                    ),

                    const SizedBox(height: 32),

                    /// MESSAGES SECTION
                    _sectionTitle("Messages"),
                    _buildListTile(
                      title: "Message settings",
                      subtitle: "Choose who can send you a message and add you to group conversations",
                      trailing: const Icon(Icons.chevron_right, color: Colors.grey),
                      onTap: () {},
                    ),

                    const SizedBox(height: 24),

                    /// COMMENTS SECTION
                    _sectionTitle("Comments"),
                    _buildSwitchTile(
                      title: "Allow comments on your Pins",
                      subtitle: "Comments will be turned on by default for your new and existing Pins",
                      value: _allowComments,
                      onChanged: (val) {
                        setState(() => _allowComments = val);
                        ref.read(settingsManagerProvider).setAllowComments(val);
                      },
                    ),
                    _buildSwitchTile(
                      title: "Filter comments on my Pins",
                      subtitle: "Hide comments from everyone on Pins you created that contain specific words or phrases.",
                      value: _filterMyComments,
                      onChanged: (val) {
                        setState(() => _filterMyComments = val);
                        ref.read(settingsManagerProvider).setFilterMyComments(val);
                      },
                    ),
                    _buildSwitchTile(
                      title: "Filter comments on others' Pins",
                      subtitle: "Hide comments from others' Pins that contain specific words or phrases.",
                      value: _filterOthersComments,
                      onChanged: (val) {
                         setState(() => _filterOthersComments = val);
                         ref.read(settingsManagerProvider).setFilterOthersComments(val);
                      },
                    ),
                    _buildListTile(
                      title: "@Mentions",
                      subtitle: "Choose who can mention you in a comment",
                      trailing: const Icon(Icons.chevron_right, color: Colors.grey),
                      onTap: () {},
                    ),

                    const SizedBox(height: 24),

                    /// BLOCK LIST SECTION
                    _sectionTitle("Block list"),
                    _buildListTile(
                      title: "Blocked accounts",
                      subtitle: "Manage people you've blocked",
                      trailing: const Icon(Icons.chevron_right, color: Colors.grey),
                      onTap: () {},
                    ),

                    const SizedBox(height: 24),

                    /// SHOPPING RECOMMENDATIONS SECTION
                    _sectionTitle("Shopping recommendations"),
                    _buildSwitchTile(
                      title: "Show similar products",
                      subtitle: "People can shop products similar to what's shown in your Pins using visual search.\n\nShopping recommendations aren't available for Pins with tagged products or paid partnership label.",
                      value: _showSimilarProducts,
                      onChanged: (val) {
                        setState(() => _showSimilarProducts = val);
                        ref.read(settingsManagerProvider).setShowSimilarProducts(val);
                      },
                    ),

                    const SizedBox(height: 24),

                    /// DOWNLOADS SECTION
                    _sectionTitle("Downloads"),
                    _buildSwitchTile(
                      title: "Video Pin downloads",
                      subtitle: "Let people download your video Pins (9:16 ratio) and share them to other platforms. These videos will feature a watermark with your username.",
                      value: _videoPinDownloads,
                      onChanged: (val) {
                        setState(() => _videoPinDownloads = val);
                        ref.read(settingsManagerProvider).setVideoPinDownloads(val);
                      },
                    ),
                    _buildSwitchTile(
                      title: "Autoplay videos on cellular data",
                      value: _autoplayVideos,
                      onChanged: (val) {
                        setState(() => _autoplayVideos = val);
                        ref.read(settingsManagerProvider).setAutoplayVideos(val);
                      },
                    ),

                    const SizedBox(height: 40),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _sectionTitle(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Text(
        text,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 16,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _buildListTile({
    required String title,
    String? subtitle,
    required Widget trailing,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: () {
        HapticFeedback.lightImpact();
        onTap();
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12),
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
                  if (subtitle != null) ...[
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: TextStyle(
                        color: const Color(0xFF8E8E8E),
                        fontSize: 14,
                        height: 1.4,
                      ),
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(width: 16),
             Padding(
              padding: const EdgeInsets.only(top: 2),
              child: trailing,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSwitchTile({
    required String title,
    String? subtitle,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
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
                if (subtitle != null) ...[
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: TextStyle(
                      color: const Color(0xFF8E8E8E),
                      fontSize: 14,
                      height: 1.4,
                    ),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(width: 16),
          Switch.adaptive(
            value: value,
            onChanged: (val) {
              onChanged(val);
              HapticFeedback.lightImpact();
            },
            activeColor: Colors.white,
            activeTrackColor: const Color(0xFF5B96F7), // Pinterest blueish active
            inactiveTrackColor: Colors.grey.shade700,
          ),
        ],
      ),
    );
  }
}
