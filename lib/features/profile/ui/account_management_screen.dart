import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_theme.dart';

class AccountManagementScreen extends ConsumerStatefulWidget {
  const AccountManagementScreen({super.key});

  @override
  ConsumerState<AccountManagementScreen> createState() => _AccountManagementScreenState();
}

class _AccountManagementScreenState extends ConsumerState<AccountManagementScreen> {
  bool _appSoundsEnabled = true;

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
                    "Account management",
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
                  color: Color(0xFF191919), // Matches the user's snippet structure with the dark aesthetic.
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
                      "Make changes to your personal information or account type",
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.6),
                        fontSize: 14, // Slightly larger
                      ),
                    ),

                    const SizedBox(height: 32),

                    _sectionTitle("Your account"),

                    _listTile(
                      title: "Personal information",
                      trailing: const Icon(Icons.chevron_right, color: Colors.grey),
                    ),

                    _emailTile(),

                    _listTile(
                      title: "Password",
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: const [
                          Text(
                            "Change password",
                            style: TextStyle(color: Colors.grey),
                          ),
                          SizedBox(width: 6),
                          Icon(Icons.chevron_right, color: Colors.grey),
                        ],
                      ),
                    ),

                    const SizedBox(height: 28),

                    _sectionTitle("Convert to a business account"),

                    Text(
                      "Grow your business or brand with tools like ads and analytics. Your content, profile and followers will stay the same.",
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.6),
                        fontSize: 13,
                        height: 1.4,
                      ),
                    ),

                    const SizedBox(height: 12),

                    _listTile(
                      title: "Convert to a business account",
                      trailing: const Icon(Icons.chevron_right, color: Colors.grey),
                    ),

                    const SizedBox(height: 28),

                    _listTile(
                      title: "App theme",
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: const [
                          Text("System default", style: TextStyle(color: Colors.grey)),
                          SizedBox(width: 6),
                          Icon(Icons.chevron_right, color: Colors.grey),
                        ],
                      ),
                    ),

                    _switchTile(),

                    const SizedBox(height: 28),

                    _sectionTitle("Deactivation and deletion"),

                    _listTile(
                      title: "Deactivate account",
                      subtitle: "Deactivate to temporarily hide your pins and profile",
                      trailing: const Icon(Icons.chevron_right, color: Colors.grey),
                    ),

                    _listTile(
                      title: "Delete your data and account",
                      subtitle: "Permanently delete your data and everything associated with your account",
                      trailing: const Icon(Icons.chevron_right, color: Colors.grey),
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

  /// ---------- WIDGETS ----------

  Widget _sectionTitle(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Text(
        text,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Widget _listTile({
    required String title,
    String? subtitle,
    required Widget trailing,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Row(
        crossAxisAlignment: subtitle != null ? CrossAxisAlignment.start : CrossAxisAlignment.center,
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
                      height: 1.3,
                    ),
                  ),
                ],
              ],
            ),
          ),
          trailing,
        ],
      ),
    );
  }

  Widget _emailTile() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Email",
                  style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: const Color(0xFF005C42),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: const [
                      Icon(Icons.check_circle, size: 14, color: Colors.white),
                      SizedBox(width: 6),
                      Text(
                        "Confirmed",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Column(
             crossAxisAlignment: CrossAxisAlignment.end,
             children: [
               Text(
                 "dharaneshkumarsirigiri8\n@gmail....",
                 textAlign: TextAlign.right,
                 style: TextStyle(
                   color: const Color(0xFF8E8E8E),
                   fontSize: 14,
                   height: 1.3,
                 ),
               ),
             ],
          ),
          const SizedBox(width: 8),
          const Icon(Icons.chevron_right, color: Colors.grey),
        ],
      ),
    );
  }

  Widget _switchTile() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                 const Text(
                  "App sounds",
                  style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
                ),
                 const SizedBox(height: 4),
                 Text(
                   "Turn on app sounds from the Pinterest app",
                   style: TextStyle(color: const Color(0xFF8E8E8E), fontSize: 14),
                 ),
              ],
            ),
          ),
          Switch.adaptive(
            value: _appSoundsEnabled,
            onChanged: (value) {
               setState(() {
                 _appSoundsEnabled = value;
               });
               HapticFeedback.lightImpact();
            },
            activeColor: Colors.white,
            activeTrackColor: const Color(0xFF5B96F7),
            inactiveTrackColor: Colors.grey.shade700,
          ),
        ],
      ),
    );
  }
}
