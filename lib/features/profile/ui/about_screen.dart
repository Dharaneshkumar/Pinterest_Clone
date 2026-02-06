import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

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
                  const Expanded(
                    child: Center(
                      child: Text(
                        "About",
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

            /// CONTENT LIST
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                children: [
                  const Text(
                    "Version",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    "14.3.0 (14038010)",
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.8),
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 32),
                  const Text(
                    "Licenses",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 24),
                  
                  const Text(
                    "Android Open Source Notices",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    "Copyright © 2016 Pinterest Inc. All rights reserved.",
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.8),
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    "Pinterest for Android devices is built using open source software:",
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.8),
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 24),

                  _buildLicenseItem(
                    title: "AWS SDK for Android - AWS KMS\nAWS SDK for Android - Amazon S3\nAWS SDK for Android - Core Runtime",
                    license: "Amazon Software License",
                    link: "https://github.com/aws/aws-sdk-android",
                  ),
                  _buildLicenseItem(
                    title: "Activity",
                    license: "The Apache Software License, Version 2.0\nCopyright 2019 The Android Open Source Project",
                    link: "https://developer.android.com/jetpack/androidx/releases/activity#1.8.2",
                  ),
                  _buildLicenseItem(
                    title: "Activity Compose",
                    license: "The Apache Software License, Version 2.0\nCopyright 2021 The Android Open Source Project",
                    link: "https://developer.android.com/jetpack/androidx/releases/activity#1.8.2",
                  ),
                  _buildLicenseItem(
                    title: "Activity Kotlin Extensions",
                    license: "The Apache Software License, Version 2.0\nCopyright 2018 The Android Open Source Project",
                    link: "https://developer.android.com/jetpack/androidx/releases/activity#1.8.2",
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLicenseItem({
    required String title,
    required String license,
    required String link,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 15,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            license,
            style: TextStyle(
              color: Colors.white.withOpacity(0.8),
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 4),
          InkWell(
            onTap: () async {
               final Uri url = Uri.parse(link);
               await launchUrl(url);
            },
            child: Text(
              link,
              style: const TextStyle(
                color: Colors.white, // Links appear white/underlined usually, or just white
                fontSize: 14,
                decoration: TextDecoration.underline,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
