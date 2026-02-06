import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class ReportsAndViolationsScreen extends ConsumerStatefulWidget {
  const ReportsAndViolationsScreen({super.key});

  @override
  ConsumerState<ReportsAndViolationsScreen> createState() => _ReportsAndViolationsScreenState();
}

class _ReportsAndViolationsScreenState extends ConsumerState<ReportsAndViolationsScreen> {
  int _selectedTabIndex = 0; // 0 for "Your account", 1 for "Your reports"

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
                    child: Text(
                      "Reports and violations center",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                      overflow: TextOverflow.ellipsis,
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
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      /// DESCRIPTION
                      RichText(
                        text: TextSpan(
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.9), // Slightly brighter than 0.6 due to density of text
                            fontSize: 14,
                            height: 1.5,
                            fontFamily: 'Roboto',
                          ),
                          children: [
                            const TextSpan(
                              text: "Find information related to boards, comments, Pins, or profiles that violate our Community Guidelines or local law. If you believe we've mistakenly taken action, you can submit an appeal within 6 months of our action. ",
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

                      /// TABS
                      Row(
                        children: [
                          _buildTabItem(0, "Your account"),
                          const SizedBox(width: 24),
                          _buildTabItem(1, "Your reports"),
                        ],
                      ),
                      
                      const SizedBox(height: 32),

                      /// BLUE BANNER CONTENT
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: const Color(0xFF133682), // Deep blue similar to screenshot
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                const Icon(Icons.info, color: Color(0xFFA5C0FF), size: 20), // Light blue icon
                                const SizedBox(width: 8),
                                const Text(
                                  "Nothing to see here!",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 18, // Bit larger and bold
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            Padding(
                              padding: const EdgeInsets.only(left: 28), // Align with text above
                              child: Text(
                                _selectedTabIndex == 0 
                                    ? "Looks like you don't have violations"
                                    : "Looks like you don't have reports",
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 14,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTabItem(int index, String title) {
    final isSelected = _selectedTabIndex == index;
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedTabIndex = index;
        });
        HapticFeedback.lightImpact();
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              color: isSelected ? Colors.white : Colors.grey,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          // Underline
          Container(
            height: 2,
            width: 100, // Make it cover roughly the text width
             color: isSelected ? Colors.white : Colors.transparent,
          ),
        ],
      ),
    );
  }
}
