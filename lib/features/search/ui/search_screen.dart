import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:image_picker/image_picker.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_theme.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _searchController = TextEditingController();
  final PageController _trendingController = PageController();
  int _currentTrendingPage = 0;
  Timer? _trendingTimer;

  final List<Map<String, String>> _trendingItems = [
    {
      'title': 'Creative Fashion Looks',
      'subtitle': 'Trending now',
      'image': 'https://images.unsplash.com/photo-1595950653106-6c9ebd614d3a?q=80&w=800&auto=format&fit=crop'
    },
    {
      'title': 'Modern Architecture',
      'subtitle': 'Popular this week',
      'image': 'https://images.unsplash.com/photo-1486406146926-c627a92ad1ab?q=80&w=800&auto=format&fit=crop'
    },
    {
      'title': 'Minimalist Home Decor',
      'subtitle': 'Fresh ideas',
      'image': 'https://images.unsplash.com/photo-1598300042247-d088f8ab3a91?q=80&w=800&auto=format&fit=crop'
    },
    {
      'title': 'Street Photography',
      'subtitle': 'Daily inspiration',
      'image': 'https://images.unsplash.com/photo-1517732359359-05574577ff0a?q=80&w=800&auto=format&fit=crop'
    },
  ];

  @override
  void initState() {
    super.initState();
    _startTrendingTimer();
    _searchController.addListener(() {
      setState(() {}); // Rebuild to show/hide clear button
    });
  }

  @override
  void dispose() {
    _trendingTimer?.cancel();
    _trendingController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  void _startTrendingTimer() {
    _trendingTimer = Timer.periodic(const Duration(seconds: 4), (timer) {
      if (_currentTrendingPage < _trendingItems.length - 1) {
        _currentTrendingPage++;
      } else {
        _currentTrendingPage = 0;
      }
      if (_trendingController.hasClients) {
        _trendingController.animateToPage(
          _currentTrendingPage,
          duration: const Duration(milliseconds: 800),
          curve: Curves.easeInOutQuart,
        );
      }
    });
  }

  Future<void> _handleCamera() async {
    final ImagePicker picker = ImagePicker();
    try {
      HapticFeedback.mediumImpact();
      final XFile? image = await picker.pickImage(
        source: ImageSource.camera,
        requestFullMetadata: false,
      );

      if (image != null && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Text('Visual search initiated...'),
            behavior: SnackBarBehavior.floating,
            backgroundColor: Colors.grey[900],
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            action: SnackBarAction(
              label: 'OK',
              textColor: Colors.red,
              onPressed: () {},
            ),
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Error opening camera')),
        );
      }
    }
  }

  void _handleSearch(String query) {
    if (query.isEmpty) return;
    HapticFeedback.lightImpact();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Searching for "$query"...'),
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 1),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      appBar: AppBar(
        title: Container(
          height: 48,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            color: isDark ? const Color(0xFF2B2B2B) : AppTheme.lightGray,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            children: [
              const Icon(Icons.search, color: AppTheme.darkGray, size: 24),
              const SizedBox(width: 12),
              Expanded(
                child: TextField(
                  controller: _searchController,
                  onSubmitted: _handleSearch,
                  decoration: const InputDecoration(
                    hintText: 'Search for ideas',
                    border: InputBorder.none,
                    isDense: true,
                    hintStyle: TextStyle(color: AppTheme.darkGray, fontSize: 16),
                  ),
                ),
              ),
              if (_searchController.text.isNotEmpty)
                IconButton(
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                  icon: const Icon(Icons.close, color: AppTheme.darkGray, size: 20),
                  onPressed: () {
                    HapticFeedback.lightImpact();
                    setState(() {
                      _searchController.clear();
                    });
                  },
                ),
              const SizedBox(width: 8),
              GestureDetector(
                onTap: _handleCamera,
                child: Icon(
                  Icons.camera_alt, 
                  color: isDark ? Colors.white : Colors.black, 
                  size: 24,
                ),
              ),
            ],
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildTrendingBanner(),
            const Padding(
              padding: EdgeInsets.fromLTRB(16, 24, 16, 12),
              child: Text(
                'Ideas you might like',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
            _buildFeaturedBoards(),
            const Padding(
              padding: EdgeInsets.fromLTRB(16, 24, 16, 12),
              child: Text(
                'Popular on Pinterest',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
            _buildDiscoveryGrid(),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _buildTrendingBanner() {
    return Container(
      height: 300,
      width: double.infinity,
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: PageView.builder(
        controller: _trendingController,
        onPageChanged: (index) {
          setState(() {
            _currentTrendingPage = index;
          });
        },
        itemCount: _trendingItems.length,
        itemBuilder: (context, index) {
          final item = _trendingItems[index];
          return GestureDetector(
            onTap: () {
              HapticFeedback.lightImpact();
              context.push('/pin/${Uri.encodeComponent(item['image']!)}');
            },
            child: Stack(
              fit: StackFit.expand,
              children: [
                CachedNetworkImage(
                  imageUrl: item['image']!,
                  fit: BoxFit.cover,
                  placeholder: (context, url) => Container(color: Colors.grey[900]),
                  errorWidget: (context, url, error) => Container(color: Colors.grey[900], child: const Icon(Icons.broken_image, color: Colors.white24)),
                ),
                Container(
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [Colors.transparent, Colors.black54],
                    ),
                  ),
                ),
                Positioned(
                  bottom: 40,
                  left: 20,
                  right: 20,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item['subtitle']!,
                        style: const TextStyle(color: Colors.white, fontSize: 14),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        item['title']!,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(_trendingItems.length, (i) => AnimatedContainer(
                          duration: const Duration(milliseconds: 300),
                          width: 6,
                          height: 6,
                          margin: const EdgeInsets.symmetric(horizontal: 3),
                          decoration: BoxDecoration(
                            color: i == _currentTrendingPage ? Colors.white : Colors.white38,
                            shape: BoxShape.circle,
                          ),
                        )),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildFeaturedBoards() {
    return SizedBox(
      height: 180,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        children: [
          _buildBoardItem('Anime Aesthetic', 'https://images.unsplash.com/photo-1618336753974-aae8e04506aa?w=400'),
          _buildBoardItem('Modern Interiors', 'https://images.unsplash.com/photo-1586023492125-27b2c045efd7?w=400'),
          _buildBoardItem('Minimalist Art', 'https://images.unsplash.com/photo-1513364776144-60967b0f800f?w=400'),
        ],
      ),
    );
  }

  Widget _buildBoardItem(String title, String imageUrl) {
    return Container(
      width: 160,
      margin: const EdgeInsets.only(right: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: GestureDetector(
              onTap: () {
                HapticFeedback.lightImpact();
                context.push('/pin/${Uri.encodeComponent(imageUrl)}');
              },
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: CachedNetworkImage(
                  imageUrl: imageUrl,
                  fit: BoxFit.cover,
                  placeholder: (context, url) => Container(color: Colors.grey[900]),
                  errorWidget: (context, url, error) => Container(color: Colors.grey[900], child: const Icon(Icons.broken_image, color: Colors.white24)),
                ),
              ),
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                ),
              ),
              const Icon(Icons.check_circle, color: Colors.red, size: 14),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDiscoveryGrid() {
    final categories = [
      {'title': 'Autumn Recipes', 'image': 'https://images.unsplash.com/photo-1505935428862-770b6f24f629?w=400'},
      {'title': 'Nail Art 2024', 'image': 'https://images.unsplash.com/photo-1604654894610-df63bc536371?w=400'},
      {'title': 'Dream Homes', 'image': 'https://images.unsplash.com/photo-1600585154340-be6161a56a0c?w=400'},
      {'title': 'Style Inspo', 'image': 'https://images.unsplash.com/photo-1515886657613-9f3515b0c78f?w=400'},
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          childAspectRatio: 1.8,
        ),
        itemCount: categories.length,
        itemBuilder: (context, index) {
          final cat = categories[index];
          return GestureDetector(
            onTap: () {
              HapticFeedback.lightImpact();
              context.push('/pin/${Uri.encodeComponent(cat['image']!)}');
            },
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                image: DecorationImage(
                  image: CachedNetworkImageProvider(cat['image']!),
                  fit: BoxFit.cover,
                  colorFilter: ColorFilter.mode(
                    Colors.black.withOpacity(0.3),
                    BlendMode.darken,
                  ),
                ),
              ),
              child: Center(
                child: Text(
                  cat['title']!,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
