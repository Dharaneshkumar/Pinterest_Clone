import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../services/settings_manager.dart';

class PrivacyAndDataScreen extends ConsumerStatefulWidget {
  const PrivacyAndDataScreen({super.key});

  @override
  ConsumerState<PrivacyAndDataScreen> createState() => _PrivacyAndDataScreenState();
}

class _PrivacyAndDataScreenState extends ConsumerState<PrivacyAndDataScreen> {
  // Ads personalization toggles
  late bool _useInfoFromSites;
  late bool _usePartnerInfo;
  late bool _adsAboutPinterest;
  late bool _activityForAdsReporting;
  late bool _sharingInfoWithPartners;
  late bool _adsOffPinterest;
  
  // GenAI toggle
  late bool _useDataToTrainCanvas;

  @override
  void initState() {
    super.initState();
    final settings = ref.read(settingsManagerProvider);
    _useInfoFromSites = settings.useInfoFromSites;
    _usePartnerInfo = settings.usePartnerInfo;
    _adsAboutPinterest = settings.adsAboutPinterest;
    _activityForAdsReporting = settings.activityForAdsReporting;
    _sharingInfoWithPartners = settings.sharingInfoWithPartners;
    _adsOffPinterest = settings.adsOffPinterest;
    _useDataToTrainCanvas = settings.useDataToTrainCanvas;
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
                    "Privacy and data",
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
                    _buildDescriptionText("Manage the data Pinterest shares with advertisers and uses to improve the ads and recommendations we show you."),

                    const SizedBox(height: 32),

                    /// ADS PERSONALIZATION SECTION
                    _sectionTitle("Ads personalization"),
                    
                    _buildSwitchTile(
                      title: "Use info from sites you visit",
                      subtitle: "Allow Pinterest to use data from sites you visit to improve ads on Pinterest.",
                      value: _useInfoFromSites,
                      onChanged: (val) {
                         setState(() => _useInfoFromSites = val);
                         ref.read(settingsManagerProvider).setUseInfoFromSites(val);
                      },
                    ),
                    _buildSwitchTile(
                      title: "Use of partner info",
                      subtitle: "Allow Pinterest to use information from our partners to improve ads you see on Pinterest.",
                      value: _usePartnerInfo,
                      onChanged: (val) {
                        setState(() => _usePartnerInfo = val);
                        ref.read(settingsManagerProvider).setUsePartnerInfo(val);
                      },
                    ),
                    _buildSwitchTile(
                      title: "Ads about Pinterest",
                      subtitle: "Allow Pinterest to use your activity to improve the ads about Pinterest you're shown on other sites or apps.",
                      value: _adsAboutPinterest,
                      onChanged: (val) {
                        setState(() => _adsAboutPinterest = val);
                        ref.read(settingsManagerProvider).setAdsAboutPinterest(val);
                      },
                    ),
                    _buildSwitchTile(
                      title: "Activity for ads reporting",
                      subtitle: "Allow Pinterest to share your activity for ads performance reporting.",
                      value: _activityForAdsReporting,
                      onChanged: (val) {
                        setState(() => _activityForAdsReporting = val);
                        ref.read(settingsManagerProvider).setActivityForAdsReporting(val);
                      },
                    ),
                    _buildSwitchTile(
                      title: "Sharing info with partners",
                      subtitle: "Allow Pinterest to share your information and Pinterest activity with partners to improve the third-party ads you're shown on Pinterest.",
                      value: _sharingInfoWithPartners,
                      onChanged: (val) {
                        setState(() => _sharingInfoWithPartners = val);
                        ref.read(settingsManagerProvider).setSharingInfoWithPartners(val);
                      },
                    ),
                    _buildSwitchTile(
                      title: "Ads off Pinterest",
                      subtitle: "Allow Pinterest to use or share your information with partners to improve the ads you're shown on other apps and sites.",
                      value: _adsOffPinterest,
                      onChanged: (val) {
                        setState(() => _adsOffPinterest = val);
                        ref.read(settingsManagerProvider).setAdsOffPinterest(val);
                      },
                    ),

                    const SizedBox(height: 32),

                    /// GENAI SECTION
                    _sectionTitle("GenAI"),
                    _buildSwitchTile(
                      title: "Use your data to train Pinterest Canvas",
                      subtitle: "Allow your data to be used to help train Pinterest Canvas.",
                      value: _useDataToTrainCanvas,
                      onChanged: (val) {
                        setState(() => _useDataToTrainCanvas = val);
                        ref.read(settingsManagerProvider).setUseDataToTrainCanvas(val);
                      },
                    ),

                    const SizedBox(height: 24),
                    
                    // Links
                    _buildListTile(
                      title: "Delete your data and account",
                      subtitle: "Delete your data and account",
                      onTap: () {},
                    ),
                    _buildListTile(
                      title: "Request your data",
                      subtitle: "Request a copy of the info Pinterest collects about you.",
                      onTap: () {},
                    ),

                    const SizedBox(height: 32),
                    
                    /// CACHED DATA SECTION
                    _sectionTitle("Cached data"),
                    _buildListTile(
                      title: "Clear app cache",
                      onTap: () {},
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
          fontWeight: FontWeight.bold, // Slightly less bold than header?
        ),
      ),
    );
  }
  
  Widget _buildDescriptionText(String text) {
    return RichText(
      text: TextSpan(
        style: TextStyle(
          color: Colors.white.withOpacity(0.6),
          fontSize: 14,
          height: 1.4,
          fontFamily: 'Roboto', // Assuming default system font, matching generic look
        ),
        children: [
          TextSpan(text: "$text "),
           TextSpan(
            text: "Learn more",
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              decoration: TextDecoration.underline,
            ),
            recognizer: TapGestureRecognizer()..onTap = () {
               HapticFeedback.lightImpact();
            },
          ),
        ],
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
                const SizedBox(height: 4),
                 RichText(
                  text: TextSpan(
                    style: const TextStyle(
                      color: Color(0xFF8E8E8E),
                      fontSize: 14,
                      height: 1.4,
                    ),
                    children: [
                      TextSpan(text: "$subtitle "),
                      TextSpan(
                        text: "Learn more",
                        style: const TextStyle(
                          decoration: TextDecoration.underline,
                        ),
                        recognizer: TapGestureRecognizer()..onTap = () {
                           HapticFeedback.lightImpact();
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 16),
          Switch.adaptive(
            value: value,
            onChanged: (val) {
              HapticFeedback.lightImpact();
              onChanged(val);
            },
            activeColor: Colors.white,
            activeTrackColor: const Color(0xFF5B96F7), // Pinterest blueish active
            inactiveTrackColor: Colors.grey.shade700,
          ),
        ],
      ),
    );
  }

  Widget _buildListTile({
    required String title,
    String? subtitle,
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
                    if (subtitle.contains("Request a copy"))
                       RichText(
                        text: TextSpan(
                          style: const TextStyle(
                            color: Color(0xFF8E8E8E),
                            fontSize: 14,
                            height: 1.4,
                          ),
                          children: [
                            TextSpan(text: subtitle.replaceAll(" Learn more", "") + " "), // Just in case
                             TextSpan(
                              text: "Learn more",
                              style: const TextStyle(
                                decoration: TextDecoration.underline,
                              ),
                              recognizer: TapGestureRecognizer()..onTap = () {
                                 HapticFeedback.lightImpact();
                              },
                            ),
                          ],
                        ),
                      )
                    else 
                       Text(
                        subtitle,
                        style: const TextStyle(
                          color: Color(0xFF8E8E8E),
                          fontSize: 14,
                          height: 1.4,
                        ),
                      ),
                  ],
                ],
              ),
            ),
            const Padding(
              padding: EdgeInsets.only(top: 2),
              child: Icon(Icons.chevron_right, color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }
}
