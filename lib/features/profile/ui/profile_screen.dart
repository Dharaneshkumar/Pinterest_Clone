import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:go_router/go_router.dart';
import 'package:pinterest/features/home/domain/entities/pin_entity.dart';
import '../providers/profile_providers.dart';
import '../../../../core/services/auth_service.dart';
import 'package:pinterest/features/home/presentation/providers/home_provider.dart';
import '../../common/widgets/pin_card.dart';
import '../../common/widgets/create_bottom_sheet.dart';
import '../../../core/theme/app_theme.dart';

class ProfileScreen extends ConsumerStatefulWidget {
  const ProfileScreen({super.key});

  @override
  ConsumerState<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends ConsumerState<ProfileScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;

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

  bool _isFilterLoading = false;
  String _selectedLayout = 'Compact';
  int _selectedFilterIndex = -1; // Show all pins by default
  int _selectedCollageFilterIndex = 0;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final homeState = ref.watch(homeProvider);
    final pins = homeState.pins;
    final user = ref.watch(authServiceProvider).currentUser;

    return Scaffold(
      backgroundColor: isDark ? AppTheme.pitchBlack : Colors.white,
      appBar: AppBar(
        toolbarHeight: 60,
        backgroundColor: Colors.transparent,
        automaticallyImplyLeading: false,
        title: Row(
          children: [
            GestureDetector(
              onTap: () => context.push('/settings'),
              child: CircleAvatar(
                radius: 20,
                backgroundColor: const Color(0xFFFF3377),
                backgroundImage: user?.imageUrl != null ? NetworkImage(user!.imageUrl!) : null,
                child: user?.imageUrl == null 
                  ? Text(user?.initials ?? 'U', style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold))
                  : null,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: TabBar(
                controller: _tabController,
                isScrollable: true,
                tabAlignment: TabAlignment.start,
                indicatorColor: isDark ? Colors.white : AppTheme.black,
                indicatorWeight: 2,
                labelColor: isDark ? Colors.white : AppTheme.black,
                unselectedLabelColor: AppTheme.darkGray,
                dividerColor: Colors.transparent,
                labelStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                padding: EdgeInsets.zero,
                labelPadding: const EdgeInsets.symmetric(horizontal: 16),
                tabs: const [
                  Tab(text: 'Pins'),
                  Tab(text: 'Boards'),
                  Tab(text: 'Collages'),
                ],
              ),
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          _buildSearchRow(context),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                _buildPinsTab(pins),
                _buildBoardsTab(context),
                _buildCollagesTab(context),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchRow(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: [
          Expanded(
            child: Container(
              height: 44,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                color: isDark ? const Color(0xFF2B2B2B) : AppTheme.lightGray,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: isDark ? Colors.white24 : Colors.transparent),
              ),
              child: const Row(
                children: [
                  Icon(Icons.search, color: AppTheme.darkGray, size: 20),
                  SizedBox(width: 8),
                  Text('Search your Pins', style: TextStyle(color: AppTheme.darkGray)),
                ],
              ),
            ),
          ),
          const SizedBox(width: 12),
          GestureDetector(
            onTap: () {
              HapticFeedback.mediumImpact();
              showModalBottomSheet(
                context: context,
                backgroundColor: Colors.transparent,
                isScrollControlled: true,
                builder: (context) => const CreateBottomSheet(),
              );
            },
            child: const Icon(Icons.add, size: 30),
          ),
        ],
      ),
    );
  }

  final List<PinEntity> _savedPins = [
    PinEntity(
      id: 'saved_1',
      imageUrl: 'https://images.unsplash.com/photo-1595950653106-6c9ebd614d3a?w=400',
      title: 'Vibrant Art',
      photographer: 'Art Studio',
      photographerUrl: '',
      aspectRatio: 0.7,
    ),
    PinEntity(
      id: 'saved_2',
      imageUrl: 'https://images.unsplash.com/photo-1557683316-973673baf926?w=400',
      title: 'Minimalist Design',
      photographer: 'Design Co',
      photographerUrl: '',
      aspectRatio: 1.2,
    ),
    PinEntity(
      id: 'saved_3',
      imageUrl: 'https://images.unsplash.com/photo-1541701494587-cb58502866ab?w=400',
      title: 'Modern Architecture',
      photographer: 'Arch Daily',
      photographerUrl: '',
      aspectRatio: 0.8,
    ),
    PinEntity(
      id: 'saved_4',
      imageUrl: 'https://images.unsplash.com/photo-1618336753974-aae8e04506aa?w=400',
      title: 'Anime Aesthetic',
      photographer: 'Otaku World',
      photographerUrl: '',
      aspectRatio: 1.5,
    ),
    PinEntity(
      id: 'saved_5',
      imageUrl: 'https://images.unsplash.com/photo-1586023492125-27b2c045efd7?w=400',
      title: 'Interior Inspo',
      photographer: 'Home Decor',
      photographerUrl: '',
      aspectRatio: 1.0,
    ),
    PinEntity(
      id: 'saved_6',
      imageUrl: 'https://images.unsplash.com/photo-1513364776144-60967b0f800f?w=400',
      title: 'Abstract Expression',
      photographer: 'Gallery X',
      photographerUrl: '',
      aspectRatio: 0.75,
    ),
  ];

  Widget _buildPinsTab(List<dynamic> pins) {
    return Column(
      children: [
        _buildPinsFilters(),
        Expanded(
          child: _isFilterLoading 
            ? const Center(child: _LoadingDots())
            : _selectedFilterIndex == -1 
                ? MasonryGridView.count(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    crossAxisCount: 2,
                    mainAxisSpacing: 12,
                    crossAxisSpacing: 12,
                    itemCount: _savedPins.length,
                    itemBuilder: (context, index) {
                      return PinCard(
                        pin: _savedPins[index],
                        heroTagPrefix: 'profile_saved_',
                      );
                    },
                  )
                : _selectedFilterIndex == 0 
                  ? _buildFavoritesEmptyState()
                  : _buildCreatedEmptyState(),
        ),
      ],
    );
  }


  void _simulateFilterLoading(int index) {
    setState(() {
      _isFilterLoading = true;
      _selectedFilterIndex = index;
    });
    Future.delayed(const Duration(milliseconds: 800), () {
      if (mounted) {
        setState(() => _isFilterLoading = false);
      }
    });
  }

  Widget _buildPinsFilters() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: [
          GestureDetector(
            onTap: () {
              HapticFeedback.lightImpact();
              _showLayoutOptions();
            },
            child: Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: const Color(0xFF2B2B2B),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(Icons.grid_view_rounded, size: 24, color: Colors.white),
            ),
          ),
          const SizedBox(width: 8),
          _buildFilterChip('Favorites', Icons.star, isSelected: _selectedFilterIndex == 0, onSelected: () {
            _simulateFilterLoading(_selectedFilterIndex == 0 ? -1 : 0);
          }),
          const SizedBox(width: 8),
          _buildFilterChip('Created by you', null, isSelected: _selectedFilterIndex == 1, onSelected: () {
            _simulateFilterLoading(_selectedFilterIndex == 1 ? -1 : 1);
          }),
        ],
      ),
    );
  }

  void _showLayoutOptions() {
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
          padding: const EdgeInsets.symmetric(vertical: 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Padding(
                padding: EdgeInsets.only(bottom: 12),
                child: Text('Feed layout options', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              ),
              _buildLayoutItem('Wide'),
              _buildLayoutItem('Standard'),
              _buildLayoutItem('Compact'),
              const SizedBox(height: 12),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () => Navigator.pop(context),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: isDark ? Colors.white12 : Colors.black12,
                      foregroundColor: isDark ? Colors.white : Colors.black,
                      elevation: 0,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
                    ),
                    child: const Text('Close'),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildLayoutItem(String label) {
    bool isSelected = _selectedLayout == label;
    return ListTile(
      title: Text(label, style: const TextStyle(fontWeight: FontWeight.w500)),
      trailing: isSelected ? const Icon(Icons.check, color: Colors.white) : null,
      onTap: () {
        setState(() => _selectedLayout = label);
        Navigator.pop(context);
        HapticFeedback.lightImpact();
      },
    );
  }

  Widget _buildFavoritesEmptyState() {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 40),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              height: 280,
              width: double.infinity,
              child: Stack(
                alignment: Alignment.center,
                clipBehavior: Clip.none,
                children: [
                  // Background Circle
                  Container(
                    width: 220,
                    height: 220,
                    decoration: const BoxDecoration(
                      color: Color(0xFF2B184F), // Deep purple from image
                      shape: BoxShape.circle,
                    ),
                  ),
                  // Cupcake Card (Left)
                  Positioned(
                    left: 20,
                    top: 60,
                    child: _buildMockPinCard(
                      'https://images.unsplash.com/photo-1519869325930-281384150729?w=400',
                      Colors.red,
                      0.8,
                    ),
                  ),
                  // Flowers Card (Top Right)
                  Positioned(
                    right: 40,
                    top: -10,
                    child: _buildMockPinCard(
                      'https://images.unsplash.com/photo-1526047932273-341f2a7631f9?w=400',
                      null,
                      1.1,
                      showStar: false,
                    ),
                  ),
                  // Blue Lamp Card (Bottom Right)
                  Positioned(
                    right: 30,
                    bottom: 10,
                    child: _buildMockPinCard(
                      'https://images.unsplash.com/photo-1506377295352-e3154d43ea9e?w=400',
                      const Color(0xFFFFB74D), // Soft Orange Star
                      0.9,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),
            const Text(
              'Play favorites',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            const Text(
              'Sometimes you extra love a Pin. Tap the star on any Pins you’ve saved and they’ll show up here. Easy.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.white70, fontSize: 16, height: 1.4),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMockPinCard(String url, Color? starColor, double aspectRatio, {bool showStar = true}) {
    return Container(
      width: 110,
      height: 145,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.4),
            blurRadius: 25,
            offset: const Offset(0, 12),
          )
        ],
      ),
      padding: const EdgeInsets.only(top: 6, left: 6, right: 6, bottom: 20), // Polaroid effect
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: CachedNetworkImage(
              imageUrl: url, 
              fit: BoxFit.cover, 
              width: double.infinity, 
              height: 110,
            ),
          ),
          if (showStar && starColor != null)
            Positioned(
              top: -18,
              left: -18,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  const Icon(Icons.star, color: Colors.white, size: 44),
                  Icon(Icons.star, color: starColor, size: 34),
                ],
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildCreatedEmptyState() {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 40),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Custom Palette Illustration
            Container(
              width: 220,
              height: 220,
              decoration: const BoxDecoration(
                color: Color(0xFF4A154B), // Deep purple background
                shape: BoxShape.circle,
              ),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  // Palette Shape (Simplified as a slightly offset circle for the look)
                  Container(
                    width: 170,
                    height: 170,
                    decoration: const BoxDecoration(
                      color: Color(0xFFFFD1F1), // Light pink palette
                      shape: BoxShape.circle,
                    ),
                  ),
                  // Paint Spots
                  ...[
                    _buildPaintSpot(-40, -30, const Color(0xFFFF4081), 35),
                    _buildPaintSpot(-30, 40, const Color(0xFFFF5722), 40),
                    _buildPaintSpot(40, -10, const Color(0xFF9C27B0), 30),
                    _buildPaintSpot(20, 50, const Color(0xFFFF9800), 45),
                    _buildPaintSpot(50, -40, const Color(0xFFE91E63), 25),
                  ],
                  // Brush (Represented as a tilted bar)
                  Positioned(
                    right: 40,
                    top: 30,
                    child: Transform.rotate(
                      angle: -0.8,
                      child: Container(
                        width: 10,
                        height: 120,
                        decoration: BoxDecoration(
                          color: const Color(0xFF795548),
                          borderRadius: BorderRadius.circular(5),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 48),
            const Text(
              'Create your first Pin',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white),
            ),
            const SizedBox(height: 16),
            const Text(
              'Found something new? Create Pins with images, videos and links to share your inspiration — or save it just for you.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.white70, fontSize: 16, height: 1.4),
            ),
            const SizedBox(height: 40),
            ElevatedButton(
              onPressed: () {
                HapticFeedback.mediumImpact();
                showModalBottomSheet(
                  context: context,
                  backgroundColor: Colors.transparent,
                  isScrollControlled: true,
                  builder: (context) => const CreateBottomSheet(),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFE60023), // Pinterest Red
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                elevation: 0,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
              ),
              child: const Text('Create a Pin', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPaintSpot(double top, double left, Color color, double size) {
    return Positioned(
      top: 110 + top,
      left: 110 + left,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: color.withOpacity(0.8),
          shape: BoxShape.circle,
        ),
      ),
    );
  }

  Widget _buildFilterChip(String label, IconData? icon, {bool isSelected = false, VoidCallback? onSelected}) {
    return GestureDetector(
      onTap: () {
        HapticFeedback.lightImpact();
        onSelected?.call();
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? Colors.white : const Color(0xFF2B2B2B),
          borderRadius: BorderRadius.circular(25),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null) ...[
              Icon(icon, size: 18, color: isSelected ? Colors.black : Colors.white),
              const SizedBox(width: 6),
            ],
            Text(
              label, 
              style: TextStyle(
                color: isSelected ? Colors.black : const Color(0xFF9E9E9E), 
                fontWeight: FontWeight.bold, 
                fontSize: 14
              )
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState({
    required String title,
    required String subtitle,
    required String buttonText,
    required IconData icon,
    required Color iconColor,
  }) {
    return Padding(
      padding: const EdgeInsets.all(40.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 200,
            height: 200,
            decoration: BoxDecoration(
              color: iconColor.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, size: 100, color: iconColor),
          ),
          const SizedBox(height: 32),
          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          Text(
            subtitle,
            textAlign: TextAlign.center,
            style: const TextStyle(color: AppTheme.darkGray, fontSize: 16),
          ),
          const SizedBox(height: 32),
          ElevatedButton(
            onPressed: () {
              HapticFeedback.mediumImpact();
              context.push('/create');
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.pinterestRed,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
            ),
            child: Text(buttonText, style: const TextStyle(fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }

  Widget _buildBoardsTab(BuildContext context) {
    return _buildEmptyState(
      title: 'Organize your ideas',
      subtitle: 'Pins are sparks of inspiration. Boards are where they live. Create boards to organize your Pins your way.',
      buttonText: 'Create a board',
      icon: Icons.dashboard_customize_outlined,
      iconColor: Colors.orangeAccent,
    );
  }

  Widget _buildCollagesTab(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Row(
            children: [
              _buildFilterChip('Created by you', null, isSelected: _selectedCollageFilterIndex == 0, onSelected: () {
                setState(() => _selectedCollageFilterIndex = 0);
                HapticFeedback.lightImpact();
              }),
              const SizedBox(width: 8),
              _buildFilterChip('In progress', null, isSelected: _selectedCollageFilterIndex == 1, onSelected: () {
                setState(() => _selectedCollageFilterIndex = 1);
                HapticFeedback.lightImpact();
              }),
            ],
          ),
        ),
        Expanded(
          child: _selectedCollageFilterIndex == 0
              ? _buildCollageCreatedEmptyState()
              : _buildCollageInProgressEmptyState(),
        ),
      ],
    );
  }

  Widget _buildCollageCreatedEmptyState() {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 40),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _buildCollageIllustration(),
            const SizedBox(height: 32),
            const Text(
              'Make your first collage',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            const Text(
              'Snip-and-paste the best parts of your favorite Pins to create something completely new.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.white70, fontSize: 16, height: 1.4),
            ),
            const SizedBox(height: 32),
            _buildCreateCollageButton(),
          ],
        ),
      ),
    );
  }

  Widget _buildCollageInProgressEmptyState() {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 40),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _buildCollageIllustration(),
            const SizedBox(height: 32),
            const Text(
              "You don't have any collages in progress!",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            const Text(
              'Cut out and combine anything visual that inspires you to create a collage',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.white70, fontSize: 16, height: 1.4),
            ),
            const SizedBox(height: 32),
            _buildCreateCollageButton(),
          ],
        ),
      ),
    );
  }

  Widget _buildCreateCollageButton() {
    return ElevatedButton(
      onPressed: () {
        HapticFeedback.mediumImpact();
        showModalBottomSheet(
          context: context,
          backgroundColor: Colors.transparent,
          isScrollControlled: true,
          builder: (context) => const CreateBottomSheet(),
        );
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFFE60023), // Pinterest Red
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
      ),
      child: const Text('Create collage', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
    );
  }

  Widget _buildCollageIllustration() {
    return SizedBox(
      width: 220,
      height: 220,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            width: 200,
            height: 200,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Color(0xFF2B184F), Color(0xFF201335)],
              ),
              shape: BoxShape.circle,
            ),
          ),
          Positioned(
            left: 50,
            top: 60,
            child: Transform.rotate(
              angle: -0.2,
              child: Container(
                width: 100,
                height: 120,
                decoration: BoxDecoration(
                  color: const Color(0xFFE1BEE7).withOpacity(0.3),
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
          ),
          Positioned(
            right: 60,
            top: 50,
            child: Transform.rotate(
              angle: 0.1,
              child: Container(
                width: 90,
                height: 100,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.9),
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(5),
                    topRight: Radius.circular(5),
                    bottomLeft: Radius.circular(40),
                  ),
                ),
              ),
            ),
          ),
          Positioned(
            bottom: 50,
            left: 60,
            child: Transform.rotate(
              angle: -0.5,
              child: Container(
                width: 40,
                height: 40,
                decoration: const BoxDecoration(
                  color: Color(0xFFFF5252),
                  borderRadius: BorderRadius.all(Radius.circular(8)),
                ),
              ),
            ),
          ),
          Positioned(
            bottom: 45,
            right: 70,
            child: Transform.rotate(
              angle: 0.3,
              child: Container(
                width: 35,
                height: 50,
                decoration: const BoxDecoration(
                  color: Color(0xFFFFAB40),
                  borderRadius: BorderRadius.all(Radius.circular(8)),
                ),
              ),
            ),
          ),
          Positioned(
            top: 40,
            right: 40,
            child: Transform.rotate(
              angle: -0.5,
              child: const Icon(
                Icons.content_cut_rounded,
                size: 100,
                color: Color(0xFF536DFE),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _LoadingDots extends StatefulWidget {
  const _LoadingDots();

  @override
  State<_LoadingDots> createState() => _LoadingDotsState();
}

class _LoadingDotsState extends State<_LoadingDots> with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: const Duration(seconds: 1))..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: RotationTransition(
        turns: _controller,
        child: SizedBox(
          width: 40,
          height: 40,
          child: Stack(
            children: List.generate(3, (index) {
              final angle = (index * 120) * 3.14159 / 180;
              return Positioned(
                left: 20 + 12 * (index == 0 ? 0 : (index == 1 ? 0.866 : -0.866)),
                top: 20 + 12 * (index == 0 ? -1 : (index == 1 ? 0.5 : 0.5)),
                child: Container(
                  width: 6,
                  height: 6,
                  decoration: const BoxDecoration(color: Colors.white54, shape: BoxShape.circle),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}
