import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';

class ManageNotificationsScreen extends StatelessWidget {
  const ManageNotificationsScreen({super.key});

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
                    "Manage Notifications",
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
                    _sectionTitle("Pins you published"),
                    _buildNotificationItem("Comments", "Push on, in-app on"),
                    _buildNotificationItem("Reactions", "Push on, in-app on"),
                    _buildNotificationItem("Saves", "Push on"),
                    _buildNotificationItem("Views and impressions", "Push on, in-app on"),
                    _buildNotificationItem("Collages", "Push on"),

                    const SizedBox(height: 32),
                    _sectionTitle("Pins you saved"),
                    _buildNotificationItem("Comments", "Push on, in-app on"),
                    _buildNotificationItem("Mentions", "Push on, in-app on"),
                    _buildNotificationItem("Reminders", "Push on, in-app on"),
                    _buildNotificationItem("Comments with photos", "Push on, in-app on"),

                    const SizedBox(height: 32),
                    _sectionTitle("Activity from creators"),
                    _buildNotificationItem("New Pins from creators you follow", "Push on, in-app on"),
                    _buildNotificationItem("New Pins from creators you might like", "Push on, in-app on"),

                    const SizedBox(height: 32),
                    _sectionTitle("Boards and searches"),
                    _buildNotificationItem("Boards you might like", "Push on, email on, in-app on"),
                    _buildNotificationItem("Searches you might like", "Push on, email on, in-app on"),

                    const SizedBox(height: 32),
                    _sectionTitle("Pin Picks"),
                    _buildNotificationItem("Pins inspired by your recent activity", "Push on, email on, in-app on"),
                    _buildNotificationItem("Pins picked for you", "Push on, email on, in-app on"),
                    _buildNotificationItem("Popular Pins", "Push on, email on, in-app on"),

                    const SizedBox(height: 32),
                    _sectionTitle("Social"),
                    _buildNotificationItem("Group board updates", "Push on, email on, in-app on"),
                    _buildNotificationItem("Group board invites", "Push on"),
                    _buildNotificationItem("Messages", "Push on, email on, in-app on"),

                    const SizedBox(height: 32),
                    _sectionTitle("Shopping"),
                    _buildNotificationItem("Price drops", "Push on, email on, in-app on"),

                    const SizedBox(height: 32),
                    _sectionTitle("Others"),
                    _buildNotificationItem("Pinterest announcements", "Email on"),
                    _buildNotificationItem("Surveys and quizzes", "Email on"),
                    _buildNotificationItem("Reports and violations center updates", "Email on"),
                    _buildNotificationItem("Activity on Shuffles", "Email on"),

                    const SizedBox(height: 48),
                    _buildNotificationItem(
                      "How you get notifications",
                      "Turn on or turn off all notifications",
                      isHeaderStyle: true,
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
          fontSize: 18,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _buildNotificationItem(String title, String subtitle, {bool isHeaderStyle = false}) {
    return InkWell(
      onTap: () {
        HapticFeedback.lightImpact();
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: isHeaderStyle ? 18 : 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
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
              ),
            ),
            const SizedBox(width: 8),
            const Icon(
              Icons.keyboard_arrow_down, 
              color: Colors.white, 
              size: 28,
            ),
          ],
        ),
      ),
    );
  }
}
