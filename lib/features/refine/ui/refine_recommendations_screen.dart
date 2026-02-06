import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:go_router/go_router.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:shimmer/shimmer.dart';
import '../../../../core/theme/app_theme.dart';

class RefineRecommendationsScreen extends StatefulWidget {
  const RefineRecommendationsScreen({super.key});

  @override
  State<RefineRecommendationsScreen> createState() => _RefineRecommendationsScreenState();
}

class _RefineRecommendationsScreenState extends State<RefineRecommendationsScreen> 
    with TickerProviderStateMixin {
  late TabController _tabController;
  late AnimationController _dotsController;
  late Animation<double> _dotsAnimation;
  late AnimationController _staggerController;
  
  bool _isLoading = true;
  final List<String> _tabs = ['Pins', 'Interests', 'Boards', 'Following', 'GenAI interests'];
  
  // State for GenAI switches
  final Map<String, bool> _genAIStates = {
    'Architecture': true,
    'Art': true,
    'Beauty': true,
    'Children\'s fashion': true,
    'Entertainment': true,
    'Food and drinks': true,
    'Health': true,
    'Home decor': true,
    'Men\'s fashion': true,
    'Sport': true,
    'Women\'s fashion': true,
  };

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: _tabs.length, vsync: this);
    
    _dotsController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    )..repeat();

    _dotsAnimation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _dotsController, curve: Curves.linear),
    );

    _staggerController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    );

    // Initial loading simulation
    _startLoading();

    _tabController.addListener(() {
      if (!_tabController.indexIsChanging) {
        _startLoading();
      }
    });
  }

  void _startLoading() {
    setState(() => _isLoading = true);
    _staggerController.reset();
    
    Future.delayed(const Duration(milliseconds: 1500), () {
      if (mounted) {
        setState(() => _isLoading = false);
        _staggerController.forward();
      }
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    _dotsController.dispose();
    _staggerController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white, size: 20),
          onPressed: () => context.pop(),
        ),
        centerTitle: false,
        titleSpacing: 0,
        title: const Text(
          'Refine your recommendations',
          style: TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        bottom: TabBar(
          controller: _tabController,
          isScrollable: true,
          tabAlignment: TabAlignment.start,
          indicatorColor: Colors.white,
          indicatorSize: TabBarIndicatorSize.label,
          indicatorWeight: 2,
          labelColor: Colors.white,
          unselectedLabelColor: Colors.white70,
          labelStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
          tabs: _tabs.map((tab) => Tab(text: tab)).toList(),
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildPinsTab(),
          _buildInterestsTab(),
          _buildEmptyTab(
            'Boards', 
            'Switch off a board to remove its Home tab and recommendations. Don\'t worry, this won\'t affect your board.',
            'You haven\'t created any boards. When you organize Pins into collections, they\'ll show up here.'
          ),
          _buildEmptyTab(
            'Following', 
            'Unfollow a person or brand to stop seeing their published Pins. They won\'t be notified that you\'ve unfollowed them.',
            'You\'re not following anyone or anything yet. Follow the boards, brands and people that you want to see more of in your home feed.'
          ),
          _buildGenAITab(),
        ],
      ),
    );
  }

  Widget _buildGenAITab() {
    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
      children: [
        const Text(
          'Choose GenAI interests you\'d like to see in your recommended Pins.',
          style: TextStyle(
            color: Colors.white,
            fontSize: 15,
            fontWeight: FontWeight.w400,
            height: 1.4,
          ),
        ),
        const SizedBox(height: 30),
        ..._genAIStates.keys.map((interest) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 24),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  interest,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Switch(
                  value: _genAIStates[interest]!,
                  onChanged: (value) {
                    setState(() {
                      _genAIStates[interest] = value;
                    });
                  },
                  activeColor: Colors.white,
                  activeTrackColor: const Color(0xFF4A68FF), // Pinterest/Screenshot blue
                  inactiveThumbColor: Colors.grey[400],
                  inactiveTrackColor: Colors.grey[800],
                ),
              ],
            ),
          );
        }).toList(),
      ],
    );
  }

  Widget _buildPinsTab() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 12.0, vertical: 16.0),
          child: Text(
            'Hide Pins you\'ve saved or viewed close-up',
            style: TextStyle(color: Colors.white, fontSize: 14),
          ),
        ),
        Expanded(
          child: _isLoading ? _buildLoadingOverlay() : _buildPinsGrid(),
        ),
      ],
    );
  }

  Widget _buildInterestsTab() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 12.0, vertical: 16.0),
          child: Text(
            'Edit your interests to get personalized recommendations',
            style: TextStyle(color: Colors.white, fontSize: 14),
          ),
        ),
        Expanded(
          child: _isLoading ? _buildLoadingOverlay() : _buildInterestsGrid(),
        ),
      ],
    );
  }

  Widget _buildEmptyTab(String title, String subtitle, String mainText) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 16.0),
          child: Text(
            subtitle,
            style: const TextStyle(color: Colors.white, fontSize: 14),
          ),
        ),
        const SizedBox(height: 100),
        Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 40),
            child: Text(
              mainText,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Colors.white, 
                fontSize: 18, 
                fontWeight: FontWeight.w500,
                height: 1.3,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildPinsGrid() {
    final List<Map<String, String>> mockPins = [
      {'time': '10 hours ago', 'img': 'https://images.unsplash.com/photo-1506744038136-46273834b3fb?w=400'},
      {'time': '13 hours ago', 'img': 'https://images.unsplash.com/photo-1469474968028-56623f02e42e?w=400'},
      {'time': '13 hours ago', 'img': 'https://images.unsplash.com/photo-1441974231531-c6227db76b6e?w=400'},
      {'time': '13 hours ago', 'img': 'https://images.unsplash.com/photo-1501785888041-af3ef285b470?w=400'},
      {'time': '7 months ago', 'img': 'https://images.unsplash.com/photo-1470071459604-3b5ec3a7fe05?w=400'},
      {'time': '7 months ago', 'img': 'https://images.unsplash.com/photo-1447752875215-b2761acb3c5d?w=400'},
    ];

    return MasonryGridView.count(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      crossAxisCount: 2,
      mainAxisSpacing: 20,
      crossAxisSpacing: 12,
      itemCount: mockPins.length,
      itemBuilder: (context, index) {
        return _buildStaggeredItem(
          index,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Stack(
                  children: [
                    CachedNetworkImage(
                      imageUrl: mockPins[index]['img']!,
                      fit: BoxFit.cover,
                      placeholder: (context, url) => Shimmer.fromColors(
                        baseColor: Colors.grey[900]!,
                        highlightColor: Colors.grey[800]!,
                        child: Container(height: 200, color: Colors.black),
                      ),
                      errorWidget: (context, url, error) => Container(
                        height: 200,
                        color: Colors.grey[900],
                        child: const Icon(Icons.broken_image_outlined, color: Colors.white24),
                      ),
                    ),
                    Positioned(
                      bottom: 8,
                      right: 8,
                      child: Container(
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          color: Colors.black.withOpacity(0.5),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.visibility_off_outlined, color: Colors.white, size: 20),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 8),
              Padding(
                padding: const EdgeInsets.only(left: 4),
                child: Text(
                  mockPins[index]['time']!,
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildInterestsGrid() {
    final interests = [
      {'name': 'Wallpapers', 'img': 'https://images.unsplash.com/photo-1497436072909-60f360e1d4b1?w=200'},
      {'name': 'Anime', 'img': 'https://images.unsplash.com/photo-1618336753974-aae8e04506aa?w=200'},
      {'name': 'Cars', 'img': 'https://images.unsplash.com/photo-1494976388531-d1058494cdd8?w=200'},
      {'name': 'Art', 'img': 'https://images.unsplash.com/photo-1513364776144-60967b0f800f?w=200'},
      {'name': 'Photography', 'img': 'https://images.unsplash.com/photo-1516035069174-06c58899c794?w=200'},
      {'name': 'Interior', 'img': 'https://images.unsplash.com/photo-1586023492125-27b2c045efd7?w=200'},
    ];

    return GridView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        mainAxisSpacing: 16,
        crossAxisSpacing: 12,
        childAspectRatio: 0.8,
      ),
      itemCount: interests.length,
      itemBuilder: (context, index) {
        return _buildStaggeredItem(
          index,
          child: Column(
            children: [
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Stack(
                    children: [
                      CachedNetworkImage(
                        imageUrl: interests[index]['img']!,
                        fit: BoxFit.cover,
                        width: double.infinity,
                        height: double.infinity,
                        placeholder: (context, url) => Shimmer.fromColors(
                          baseColor: Colors.grey[900]!,
                          highlightColor: Colors.grey[800]!,
                          child: Container(color: Colors.black),
                        ),
                        errorWidget: (context, url, error) => Container(
                          color: Colors.grey[900],
                          child: const Icon(Icons.broken_image_outlined, color: Colors.white24),
                        ),
                      ),
                      Positioned(
                        bottom: 4,
                        right: 4,
                        child: Container(
                          padding: const EdgeInsets.all(4),
                          decoration: const BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(Icons.add, color: Colors.black, size: 18),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 4),
              Text(
                interests[index]['name']!,
                style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w500),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildStaggeredItem(int index, {required Widget child}) {
    final animation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(
        parent: _staggerController,
        curve: Interval(
          (index * 0.1).clamp(0, 1.0),
          1.0,
          curve: Curves.easeOutQuart,
        ),
      ),
    );

    return AnimatedBuilder(
      animation: animation,
      builder: (context, child) {
        return Opacity(
          opacity: animation.value,
          child: Transform.translate(
            offset: Offset(0, 30 * (1 - animation.value)),
            child: child,
          ),
        );
      },
      child: child,
    );
  }

  Widget _buildLoadingOverlay() {
    return Center(
      child: RotationTransition(
        turns: _dotsAnimation,
        child: _buildDotsLoader(),
      ),
    );
  }

  Widget _buildDotsLoader() {
    return Container(
      width: 44,
      height: 44,
      decoration: BoxDecoration(
        color: Colors.grey[800],
        shape: BoxShape.circle,
      ),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                _dot(),
                const SizedBox(width: 3),
                _dot(),
              ],
            ),
            const SizedBox(height: 3),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                _dot(),
                const SizedBox(width: 3),
                _dot(),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _dot() {
    return Container(
      width: 6,
      height: 6,
      decoration: const BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
      ),
    );
  }
}
