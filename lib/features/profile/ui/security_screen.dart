import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../services/settings_manager.dart';

class SecurityScreen extends ConsumerStatefulWidget {
  const SecurityScreen({super.key});

  @override
  ConsumerState<SecurityScreen> createState() => _SecurityScreenState();
}

class _SecurityScreenState extends ConsumerState<SecurityScreen> {
  late bool _twoFactorAuth;
  late bool _logInWithGoogle;

  @override
  void initState() {
    super.initState();
    final settings = ref.read(settingsManagerProvider);
    _twoFactorAuth = settings.twoFactorAuth;
    _logInWithGoogle = settings.logInWithGoogle;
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
                  const Expanded(
                    child: Center(
                      child: Text(
                        "Security",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 48), // Balance back button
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
                    RichText(
                      text: TextSpan(
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.6),
                          fontSize: 14,
                          height: 1.5,
                        ),
                        children: [
                          const TextSpan(
                            text: "Include additional security like turning on two-factor authentication and checking your list of connected devices to keep your account, Pins and boards safe. ",
                          ),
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
                    ),

                    const SizedBox(height: 32),

                    /// TWO-FACTOR AUTH
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                "Two-factor authentication",
                                style: TextStyle(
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
                                    const TextSpan(
                                      text: "This makes your account extra secure. Along with your password, you'll need to enter the secret code that we text your phone each time you log in. ",
                                    ),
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
                          value: _twoFactorAuth,
                          onChanged: (val) {
                            setState(() => _twoFactorAuth = val);
                            ref.read(settingsManagerProvider).setTwoFactorAuth(val);
                            HapticFeedback.lightImpact();
                          },
                          activeColor: Colors.white,
                          activeTrackColor: const Color(0xFF5B96F7), // Pinterest blueish active
                          inactiveTrackColor: Colors.grey.shade700,
                        ),
                      ],
                    ),

                    const SizedBox(height: 32),

                    /// LOG IN WITH GOOGLE
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          "Log in with Google",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Switch.adaptive(
                          value: _logInWithGoogle,
                          onChanged: (val) {
                            setState(() => _logInWithGoogle = val);
                            ref.read(settingsManagerProvider).setLogInWithGoogle(val);
                            HapticFeedback.lightImpact();
                          },
                          activeColor: Colors.white,
                          activeTrackColor: const Color(0xFF5B96F7),
                          inactiveTrackColor: Colors.grey.shade700,
                        ),
                      ],
                    ),

                    const SizedBox(height: 32),

                    /// CONNECTED DEVICES
                    InkWell(
                      onTap: () {
                        HapticFeedback.lightImpact();
                      },
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: const [
                          Text(
                            "Connected devices",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Icon(Icons.chevron_right, color: Colors.grey),
                        ],
                      ),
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
}
