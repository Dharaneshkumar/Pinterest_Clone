import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_theme.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        centerTitle: false,
        title: const Text(
          'Inbox',
          style: TextStyle(
            color: Colors.white,
            fontSize: 28,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit, color: Colors.white, size: 24),
            onPressed: () {
              HapticFeedback.lightImpact();
              context.push('/new-message');
            },
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSectionHeader('Messages', trailing: 'See all >'),
            _buildInviteItem(),
            const SizedBox(height: 16),
            _buildSectionHeader('Updates'),
            _buildUpdatesList(),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title, {String? trailing}) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          if (trailing != null)
            GestureDetector(
              onTap: () {
                HapticFeedback.lightImpact();
                context.push('/messages');
              },
              behavior: HitTestBehavior.opaque,
              child: Text(
                trailing,
                style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildInviteItem() {
    return ListTile(
      onTap: () => _showShareSheet(context),
      leading: Container(
        width: 48,
        height: 48,
        decoration: BoxDecoration(
          color: Theme.of(context).brightness == Brightness.dark ? const Color(0xFF2B2B2B) : AppTheme.lightGray,
          shape: BoxShape.circle,
        ),
        child: const Icon(Icons.person_add_alt_1, size: 24),
      ),
      title: const Text('Invite your friends', style: TextStyle(fontWeight: FontWeight.bold)),
      subtitle: const Text('Connect to start chatting'),
    );
  }

  void _showShareSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) {
        final isDark = Theme.of(context).brightness == Brightness.dark;
        return Container(
          height: MediaQuery.of(context).size.height * 0.45,
          decoration: BoxDecoration(
            color: isDark ? const Color(0xFF2B2B2B) : Colors.white,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(32)),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.grey[600],
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              const Text(
                'Send to friends',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),
              // Search Bar in Share Sheet
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: isDark ? const Color(0xFF3D3D3D) : AppTheme.lightGray,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const TextField(
                  decoration: InputDecoration(
                    icon: Icon(Icons.search, size: 20, color: AppTheme.darkGray),
                    hintText: 'Search by name or email',
                    border: InputBorder.none,
                    hintStyle: TextStyle(fontSize: 14, color: AppTheme.darkGray),
                  ),
                ),
              ),
              const SizedBox(height: 32),
              // Share Options Grid
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildShareOption(context, 'WhatsApp', Icons.chat_bubble_outline, const Color(0xFF25D366)),
                  _buildShareOption(context, 'Messages', Icons.textsms_outlined, const Color(0xFF007AFF)),
                  _buildShareOption(context, 'Copy link', Icons.link, Colors.grey[600]!),
                  _buildShareOption(context, 'More', Icons.more_horiz, Colors.grey[600]!),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildShareOption(BuildContext context, String label, IconData icon, Color color) {
    return Column(
      children: [
        Container(
          width: 56,
          height: 56,
          decoration: BoxDecoration(
            color: color.withOpacity(0.15),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: color, size: 28),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
        ),
      ],
    );
  }

  Widget _buildUpdatesList() {
    final updates = [
      {'title': 'Big mood', 'date': '11/25', 'image': 'https://images.unsplash.com/photo-1518770660439-4636190af475?w=200'},
      {'title': 'Ideas that spark joy', 'date': '11/25', 'image': 'https://images.unsplash.com/photo-1579783902614-a3fb3927b6a5?w=200'},
      {'title': 'Inspired by you', 'date': '11/25', 'image': 'https://images.unsplash.com/photo-1494438639946-1ebd1d20bf85?w=200'},
      {'title': 'You have a good eye', 'date': '11/25', 'image': 'https://images.unsplash.com/photo-1541701494587-cb58502866ab?w=200'},
      {'title': 'Big mood', 'date': '11/25', 'image': 'https://images.unsplash.com/photo-1554034483-04fda0d3507b?w=200'},
      {'title': 'Cool posters for you', 'date': '11/25', 'image': 'https://images.unsplash.com/photo-1557683316-973673baf926?w=200'},
      {'title': 'Digital Art for you', 'date': '11/25', 'image': 'https://images.unsplash.com/photo-1550684848-fac1c5b4e853?w=200'},
    ];

    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: updates.length,
      itemBuilder: (context, index) {
        final update = updates[index];
        return ListTile(
          onTap: () {
            HapticFeedback.lightImpact();
            context.push('/pin/${Uri.encodeComponent(update['image']!)}');
          },
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          leading: Container(
            width: 50,
            height: 64,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              image: DecorationImage(
                image: NetworkImage(update['image']!),
                fit: BoxFit.cover,
              ),
            ),
          ),
          title: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              RichText(
                text: TextSpan(
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.onSurface,
                    fontSize: 15,
                  ),
                  children: [
                    TextSpan(text: '${update['title']} ', style: const TextStyle(fontWeight: FontWeight.bold)),
                    TextSpan(
                      text: '${update['date']}', 
                      style: const TextStyle(color: AppTheme.darkGray, fontSize: 13, fontWeight: FontWeight.normal)
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 2),
              const Text(
                'Check out these new ideas!',
                style: TextStyle(color: AppTheme.darkGray, fontSize: 13),
              ),
            ],
          ),
          trailing: IconButton(
            icon: const Icon(Icons.more_horiz, color: AppTheme.darkGray),
            onPressed: () {
              HapticFeedback.lightImpact();
              _showMoreUpdateOptions(context, update['title']!);
            },
          ),
        );
      },
    );
  }

  void _showMoreUpdateOptions(BuildContext context, String title) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) {
        final isDark = Theme.of(context).brightness == Brightness.dark;
        return Container(
          decoration: BoxDecoration(
            color: isDark ? const Color(0xFF2B2B2B) : Colors.white,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
          ),
          padding: const EdgeInsets.symmetric(vertical: 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Icon(Icons.thumb_down_alt_outlined),
                title: Text('See less like this: $title'),
                onTap: () {
                  Navigator.pop(context);
                  HapticFeedback.lightImpact();
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Thanks! We\'ll show you fewer updates like this.'), behavior: SnackBarBehavior.floating),
                  );
                },
              ),
              ListTile(
                leading: const Icon(Icons.report_gmailerrorred_outlined, color: Colors.red),
                title: const Text('Report update', style: TextStyle(color: Colors.red)),
                onTap: () {
                  Navigator.pop(context);
                  HapticFeedback.mediumImpact();
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Update reported.'), behavior: SnackBarBehavior.floating),
                  );
                },
              ),
            ],
          ),
        );
      },
    );
  }
}
