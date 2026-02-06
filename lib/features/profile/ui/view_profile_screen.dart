import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:go_router/go_router.dart';
import 'package:share_plus/share_plus.dart';
import '../../../core/theme/app_theme.dart';
import '../../common/widgets/create_bottom_sheet.dart';
import '../../create/ui/gallery_permission_screen.dart';
import '../../../core/services/auth_service.dart';

class ViewProfileScreen extends ConsumerStatefulWidget {
  const ViewProfileScreen({super.key});

  @override
  ConsumerState<ViewProfileScreen> createState() => _ViewProfileScreenState();
}

class _ViewProfileScreenState extends ConsumerState<ViewProfileScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  int _selectedCollageFilterIndex = 0;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  void _onSharePressed() {
    HapticFeedback.mediumImpact();
    Share.share('Check out this profile on Pinterest: https://pinterest.com/dharaneshkumars');
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final backgroundColor = isDark ? AppTheme.pitchBlack : Colors.white;

    return Scaffold(
      backgroundColor: backgroundColor,
      body: NestedScrollView(
        headerSliverBuilder: (context, innerBoxIsScrolled) {
          return [
            SliverToBoxAdapter(
              child: Column(
                children: [
                   AppBar(
                    backgroundColor: Colors.transparent,
                    elevation: 0,
                    leading: IconButton(
                      icon: Icon(Icons.chevron_left, size: 32, color: isDark ? Colors.white : Colors.black),
                      onPressed: () => context.pop(),
                    ),
                    actions: [
                      IconButton(
                        icon: Icon(Icons.share_outlined, color: isDark ? Colors.white : Colors.black),
                        onPressed: _onSharePressed,
                      ),
                      const SizedBox(width: 8),
                    ],
                  ),
                  const SizedBox(height: 10),
                  // Profile Avatar
                  Center(
                    child: Builder(
                      builder: (context) {
                        final user = ref.watch(authServiceProvider).currentUser;
                        return CircleAvatar(
                          radius: 60,
                          backgroundColor: const Color(0xFFFF3377), // Match pink from image
                          backgroundImage: user?.imageUrl != null ? NetworkImage(user!.imageUrl!) : null,
                          child: user?.imageUrl == null 
                            ? Text(
                                user?.initials ?? 'U',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 50,
                                  fontWeight: FontWeight.bold,
                                ),
                              )
                            : null,
                        );
                      }
                    ),
                  ),
                  const SizedBox(height: 16),
                  // Name
                  Builder(
                    builder: (context) {
                      final user = ref.watch(authServiceProvider).currentUser;
                      final name = (user?.firstName != null) ? '${user!.firstName} ${user.lastName ?? ""}'.trim() : 'Dharaneshkumar Sirigiri';
                      return Text(
                        name,
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: isDark ? Colors.white : Colors.black,
                        ),
                        textAlign: TextAlign.center,
                      );
                    }
                  ),
                  const SizedBox(height: 8),
                  // Username
                  Builder(
                    builder: (context) {
                      final user = ref.watch(authServiceProvider).currentUser;
                      final username = user?.username ?? user?.email.split('@')[0] ?? 'dharaneshkumars';
                      return Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(Icons.circle, size: 7, color: Colors.grey),
                          const SizedBox(width: 6),
                          Text(
                            username,
                            style: TextStyle(color: isDark ? Colors.white54 : Colors.grey[600], fontSize: 14),
                          ),
                        ],
                      );
                    }
                  ),
                  const SizedBox(height: 12),
                  // Stats
                  Text(
                    '0 followers • 0 following',
                    style: TextStyle(
                      color: isDark ? Colors.white : Colors.black, 
                      fontSize: 14, 
                      fontWeight: FontWeight.w500
                    ),
                  ),
                  const SizedBox(height: 24),
                  // Edit Profile Button
                  GestureDetector(
                    onTap: () {
                      HapticFeedback.mediumImpact();
                      context.push('/profile/edit');
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                      decoration: BoxDecoration(
                        color: const Color(0xFF2B2B2B),
                        borderRadius: BorderRadius.circular(24),
                      ),
                      child: const Text(
                        'Edit profile',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 32),
                ],
              ),
            ),
            SliverPersistentHeader(
              delegate: _SliverAppBarDelegate(
                TabBar(
                  controller: _tabController,
                  indicatorColor: isDark ? Colors.white : Colors.black,
                  indicatorWeight: 2,
                  indicatorSize: TabBarIndicatorSize.label,
                  labelColor: isDark ? Colors.white : Colors.black,
                  unselectedLabelColor: Colors.grey,
                  dividerColor: Colors.transparent,
                  labelStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                  overlayColor: WidgetStateProperty.all(Colors.transparent),
                  tabs: const [
                    Tab(text: 'Created'),
                    Tab(text: 'Saved'),
                    Tab(text: 'Collages'),
                  ],
                ),
                backgroundColor,
              ),
              pinned: true,
            ),
          ];
        },
        body: TabBarView(
          controller: _tabController,
          children: [
            _buildCreatedTab(),
            _buildSavedTab(context),
            _buildCollagesTab(),
          ],
        ),
      ),
    );
  }

  Widget _buildCreatedTab() {
    return CustomScrollView(
      slivers: [
        SliverFillRemaining(
          hasScrollBody: false,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const SizedBox(height: 40),
              Text(
                'Inspire with a Pin',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).brightness == Brightness.dark ? Colors.white : Colors.black,
                ),
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () {
                  HapticFeedback.mediumImpact();
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const GalleryPermissionScreen()),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.pinterestRed,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
                  elevation: 0,
                ),
                child: const Text('Create', style: TextStyle(fontWeight: FontWeight.bold)),
              ),
              const SizedBox(height: 40),
            ],
          ),
        )
      ],
    );
  }

  Widget _buildSavedTab(BuildContext context) {
     final isDark = Theme.of(context).brightness == Brightness.dark;
    return CustomScrollView(
      slivers: [
        SliverPadding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          sliver: SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 16),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Unorganized ideas',
                        style: TextStyle(
                          color: isDark ? Colors.white : Colors.black,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        decoration: BoxDecoration(
                          color: const Color(0xFF2B2B2B),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Text(
                          'Organize',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
              ],
            ),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          sliver: SliverGrid(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 8,
            crossAxisSpacing: 8,
            childAspectRatio: 0.7, // Estimate aspect ratio since we lose masonry layout
          ),
          delegate: SliverChildBuilderDelegate(
            (context, index) {
              // Anime/Quote style placeholder images
              final images = [
                'https://i.pinimg.com/736x/b1/4e/3f/b14e3f8ec4c207c2d9625345759759d5.jpg',
                'https://i.pinimg.com/736x/8e/52/ea/8e52ea1cb18128336d3570624d6d6749.jpg',
                'https://i.pinimg.com/736x/5f/f0/a6/5ff0a623450654019277579628045610.jpg',
                'https://i.pinimg.com/736x/d6/89/34/d68934062363533ec502396328325a74.jpg',
                'https://i.pinimg.com/736x/a7/67/e5/a767e58e085d77426188e898492451be.jpg',
                'https://i.pinimg.com/736x/e4/20/0c/e4200c541783329f6002772596e38634.jpg',
              ];
               final fallbackImages = [
                   'https://images.unsplash.com/photo-1618336753974-aae8e04506aa?w=400',
                   'https://images.unsplash.com/photo-1578632767115-351597cf2477?w=400',
                   'https://images.unsplash.com/photo-1557683316-973673baf926?w=400',
                   'https://images.unsplash.com/photo-1541701494587-cb58502866ab?w=400',
                   'https://images.unsplash.com/photo-1586023492125-27b2c045efd7?w=400',
                   'https://images.unsplash.com/photo-1513364776144-60967b0f800f?w=400',
                ];
              
              return ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Image.network(
                  fallbackImages[index],
                  fit: BoxFit.cover,
                ),
              );
            },
            childCount: 6,
          ),
        ),
        ),
      ],
    );
  }

  Widget _buildCollagesTab() {
    return Column(
      children: [
        const SizedBox(height: 16),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: [
              _buildCollageFilter('Created by you', 0),
              const SizedBox(width: 8),
              _buildCollageFilter('In progress', 1),
            ],
          ),
        ),
        Expanded(
          child: _buildCollageEmptyState(),
        ),
      ],
    );
  }

  Widget _buildCollageFilter(String label, int index) {
    final isSelected = _selectedCollageFilterIndex == index;
    return GestureDetector(
      onTap: () {
        HapticFeedback.lightImpact();
        setState(() {
          _selectedCollageFilterIndex = index;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? Colors.white : const Color(0xFF2B2B2B),
          borderRadius: BorderRadius.circular(25),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? Colors.black : const Color(0xFF9E9E9E),
            fontWeight: FontWeight.bold,
            fontSize: 14,
          ),
        ),
      ),
    );
  }

  Widget _buildCollageEmptyState() {
    final isCreatedTab = _selectedCollageFilterIndex == 0;
    
    return CustomScrollView(
      slivers: [
        SliverFillRemaining(
          hasScrollBody: false,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Collage illustration
              Container(
                width: 200,
                height: 200,
                decoration: const BoxDecoration(
                  color: Color(0xFF4A154B),
                  shape: BoxShape.circle,
                ),
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    // Scissors
                    Positioned(
                      right: 40,
                      top: 30,
                      child: Transform.rotate(
                        angle: -0.5,
                        child: const Icon(
                          Icons.content_cut,
                          size: 60,
                          color: Color(0xFF5D9CEC),
                        ),
                      ),
                    ),
                    // Paper pieces
                    Positioned(
                      left: 30,
                      top: 50,
                      child: Transform.rotate(
                        angle: -0.3,
                        child: Container(
                          width: 60,
                          height: 80,
                          decoration: BoxDecoration(
                            color: const Color(0xFFFFB3D9),
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      left: 50,
                      bottom: 40,
                      child: Container(
                        width: 50,
                        height: 50,
                        decoration: BoxDecoration(
                          color: const Color(0xFFFF6B6B),
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                    ),
                    Positioned(
                      right: 50,
                      bottom: 50,
                      child: Transform.rotate(
                        angle: 0.3,
                        child: Container(
                          width: 55,
                          height: 70,
                          decoration: BoxDecoration(
                            color: const Color(0xFFFFAA66),
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 40),
              Text(
                isCreatedTab ? 'Make your first collage' : "You don't have any collages in\nprogress!",
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 16),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 40),
                child: Text(
                  isCreatedTab 
                      ? 'Snip-and-paste the best parts of your favorite Pins to create something completely new.'
                      : 'Cut out and combine anything visual that inspires you to create a collage',
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 16,
                    height: 1.4,
                  ),
                ),
              ),
              const SizedBox(height: 32),
              ElevatedButton(
                onPressed: () {
                  HapticFeedback.mediumImpact();
                  // Show create functionality
                  showModalBottomSheet(
                    context: context,
                    backgroundColor: Colors.transparent,
                    isScrollControlled: true,
                    builder: (context) => const CreateBottomSheet(),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.pinterestRed,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 14),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                  elevation: 0,
                ),
                child: const Text(
                  'Create collage',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
              ),
              const SizedBox(height: 60),
            ],
          ),
        ),
      ],
    );
  }
}

class _SliverAppBarDelegate extends SliverPersistentHeaderDelegate {
  _SliverAppBarDelegate(this._tabBar, this.backgroundColor);

  final TabBar _tabBar;
  final Color backgroundColor;

  @override
  double get minExtent => _tabBar.preferredSize.height;
  @override
  double get maxExtent => _tabBar.preferredSize.height;

  @override
  Widget build(BuildContext context, double shrinkOffset, bool overlapsContent) {
    return Container(
      color: backgroundColor, // Match scaffold background
      child: _tabBar,
    );
  }

  @override
  bool shouldRebuild(_SliverAppBarDelegate oldDelegate) {
    return true; 
  }
}
