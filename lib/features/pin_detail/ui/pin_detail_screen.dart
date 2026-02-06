import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:pinterest/features/home/domain/entities/pin_entity.dart';
import 'package:pinterest/features/home/presentation/providers/home_provider.dart';
import '../../common/widgets/pin_card.dart';
import '../../../core/theme/app_theme.dart';

class PinDetailScreen extends ConsumerWidget {
  final String pinId;
  const PinDetailScreen({super.key, required this.pinId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final homeState = ref.watch(homeProvider);
    
    // Handle mock pins from search/notifications
    PinEntity? pin;
    if (pinId.startsWith('http')) {
      pin = PinEntity(
        id: pinId,
        imageUrl: pinId,
        title: 'Inspired Pin',
        photographer: 'Pinterest Creator',
        photographerUrl: 'https://pinterest.com',
        aspectRatio: 0.7,
      );
    } else {
      pin = homeState.pins.firstWhere(
        (p) => p.id == pinId, 
        orElse: () => homeState.pins.isNotEmpty 
          ? homeState.pins.first 
          : PinEntity(
              id: 'temp',
              imageUrl: 'https://images.unsplash.com/photo-1595950653106-6c9ebd614d3a?w=800',
              title: 'Discover Ideas',
              photographer: 'Pinterest',
              photographerUrl: 'https://pinterest.com',
              aspectRatio: 0.7,
            ),
      );
    }
    
    final morePins = homeState.pins.where((p) => p.id != pinId).toList();

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            pinned: true,
            expandedHeight: 0,
            backgroundColor: Colors.transparent,
            leading: Padding(
              padding: const EdgeInsets.all(8.0),
              child: CircleAvatar(
                backgroundColor: isDark ? Colors.black54 : Colors.white70,
                child: IconButton(
                  icon: Icon(Icons.arrow_back, color: isDark ? Colors.white : Colors.black),
                  onPressed: () => Navigator.pop(context),
                ),
              ),
            ),
            actions: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: CircleAvatar(
                  backgroundColor: isDark ? Colors.black54 : Colors.white70,
                  child: IconButton(
                    icon: Icon(Icons.share, color: isDark ? Colors.white : Colors.black),
                    onPressed: () {
                      HapticFeedback.mediumImpact();
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Opening share options...'), behavior: SnackBarBehavior.floating),
                      );
                    },
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: CircleAvatar(
                  backgroundColor: isDark ? Colors.black54 : Colors.white70,
                  child: IconButton(
                    icon: Icon(Icons.more_horiz, color: isDark ? Colors.white : Colors.black),
                    onPressed: () {
                      HapticFeedback.lightImpact();
                      _showMoreOptions(context);
                    },
                  ),
                ),
              ),
              const SizedBox(width: 8),
            ],
          ),
          SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                GestureDetector(
                  onDoubleTap: () {
                    HapticFeedback.heavyImpact();
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Added to your likes! ❤️'),
                        behavior: SnackBarBehavior.floating,
                        duration: Duration(seconds: 1),
                      ),
                    );
                  },
                  child: Hero(
                    tag: 'pin_${pin.id}',
                    child: ClipRRect(
                      borderRadius: const BorderRadius.only(
                        bottomLeft: Radius.circular(32),
                        bottomRight: Radius.circular(32),
                      ),
                      child: CachedNetworkImage(
                        imageUrl: pin.imageUrl,
                        fit: BoxFit.cover,
                        width: double.infinity,
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          GestureDetector(
                            onTap: () {
                              HapticFeedback.lightImpact();
                              context.push('/profile');
                            },
                            child: Row(
                              children: [
                                CircleAvatar(
                                  radius: 20,
                                  backgroundColor: isDark ? AppTheme.surfaceGray : AppTheme.lightGray,
                                  child: Text(
                                    pin.photographer[0], 
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: isDark ? Colors.white : Colors.black,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      pin.photographer,
                                      style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 16,
                                      ),
                                    ),
                                    const Text(
                                      'Pexels Contributor',
                                      style: TextStyle(
                                        color: AppTheme.darkGray,
                                        fontSize: 14,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          StatefulBuilder(
                            builder: (context, setState) {
                              bool isFollowing = false;
                              return ElevatedButton(
                                onPressed: () {
                                  HapticFeedback.mediumImpact();
                                  setState(() => isFollowing = !isFollowing);
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text(isFollowing ? 'Following ${pin!.photographer}' : 'Unfollowed ${pin!.photographer}'),
                                      behavior: SnackBarBehavior.floating,
                                      duration: const Duration(seconds: 1),
                                    ),
                                  );
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: isFollowing ? AppTheme.pinterestRed : (isDark ? AppTheme.surfaceGray : AppTheme.lightGray),
                                  foregroundColor: isFollowing ? Colors.white : (isDark ? Colors.white : Colors.black),
                                  elevation: 0,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(24),
                                  ),
                                ),
                                child: Text(isFollowing ? 'Following' : 'Follow'),
                              );
                            }
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),
                      Text(
                        pin.title,
                        style: Theme.of(context).textTheme.displayLarge?.copyWith(
                          fontSize: 24,
                        ),
                      ),
                      const SizedBox(height: 24),
                      Row(
                        children: [
                          GestureDetector(
                            onTap: () {
                              HapticFeedback.lightImpact();
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(content: Text('Opening comments...'), behavior: SnackBarBehavior.floating),
                              );
                            },
                            child: const Row(
                              children: [
                                Icon(Icons.chat_bubble_outline),
                                SizedBox(width: 8),
                                Text('Comments', style: TextStyle(fontWeight: FontWeight.bold)),
                              ],
                            ),
                          ),
                          const Spacer(),
                          IconButton(
                            icon: const Icon(Icons.favorite_border),
                            onPressed: () {
                              HapticFeedback.mediumImpact();
                            },
                          ),
                          const SizedBox(width: 4),
                          const Text('24'),
                        ],
                      ),
                    ],
                  ),
                ),
                const Padding(
                  padding: EdgeInsets.all(20.0),
                  child: Text(
                    'More like this',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
                ),
              ],
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            sliver: SliverMasonryGrid.count(
              crossAxisCount: 2,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              itemBuilder: (context, index) {
                return PinCard(pin: morePins[index % morePins.length]);
              },
              childCount: 10,
            ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 50)),
        ],
      ),
      bottomNavigationBar: Container(
        height: 80,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        decoration: BoxDecoration(
          color: isDark ? AppTheme.pitchBlack : Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(isDark ? 0.2 : 0.05),
              blurRadius: 10,
              offset: const Offset(0, -5),
            ),
          ],
        ),
        child: Row(
          children: [
            IconButton(
              icon: const Icon(Icons.comment_outlined, size: 28),
              onPressed: () => HapticFeedback.lightImpact(),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: ElevatedButton(
                onPressed: () {
                  HapticFeedback.lightImpact();
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Viewing original content...'), behavior: SnackBarBehavior.floating),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: isDark ? AppTheme.surfaceGray : AppTheme.lightGray,
                  foregroundColor: isDark ? Colors.white : Colors.black,
                  elevation: 0,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                ),
                child: const Text('View', style: TextStyle(fontWeight: FontWeight.bold)),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: ElevatedButton(
                onPressed: () {
                  HapticFeedback.mediumImpact();
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Pin saved to your board!'),
                      behavior: SnackBarBehavior.floating,
                      backgroundColor: Colors.red,
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.pinterestRed,
                  foregroundColor: Colors.white,
                  elevation: 0,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                ),
                child: const Text('Save', style: TextStyle(fontWeight: FontWeight.bold)),
              ),
            ),
            const SizedBox(width: 12),
            IconButton(
              icon: const Icon(Icons.share_outlined, size: 28),
              onPressed: () => HapticFeedback.lightImpact(),
            ),
          ],
        ),
      ),
    );
  }

  void _showMoreOptions(BuildContext context) {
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
          padding: const EdgeInsets.symmetric(vertical: 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildOption(context, 'Find similar Pins', Icons.image_search),
              _buildOption(context, 'Download image', Icons.download),
              _buildOption(context, 'Hide Pin', Icons.visibility_off),
              _buildOption(context, 'Report Pin', Icons.error_outline, isDestructive: true),
            ],
          ),
        );
      },
    );
  }

  Widget _buildOption(BuildContext context, String title, IconData icon, {bool isDestructive = false}) {
    return ListTile(
      leading: Icon(icon, color: isDestructive ? Colors.red : null),
      title: Text(title, style: TextStyle(color: isDestructive ? Colors.red : null)),
      onTap: () {
        Navigator.pop(context);
        HapticFeedback.lightImpact();
      },
    );
  }
}
