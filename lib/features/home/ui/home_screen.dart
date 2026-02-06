import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:go_router/go_router.dart';
import '../presentation/providers/home_provider.dart';
import '../../common/widgets/pin_card.dart';
import '../../../../core/theme/app_theme.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> with TickerProviderStateMixin {
  late TabController _tabController;
  late ScrollController _scrollController;
  late AnimationController _dotsController;
  late Animation<double> _dotsAnimation;
  bool _showUpdatePill = true;
  bool _isPulling = false;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _scrollController = ScrollController();
    
    _dotsController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    )..repeat();

    _dotsAnimation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _dotsController, curve: Curves.linear),
    );

    // Hide pill after 3 seconds
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) {
        setState(() => _showUpdatePill = false);
      }
    });

    _scrollController.addListener(() {
      final offset = _scrollController.offset;
      
      // Detect overscroll/pulling
      if (offset < -10 && !_isPulling) {
        setState(() => _isPulling = true);
      } else if (offset >= -10 && _isPulling) {
        setState(() => _isPulling = false);
      }

      if (offset > 100 && _showUpdatePill) {
        setState(() => _showUpdatePill = false);
      }
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    _scrollController.dispose();
    _dotsController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final homeState = ref.watch(homeProvider);

    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 70,
        backgroundColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
        automaticallyImplyLeading: false,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'For you',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            Container(
              width: 50,
              height: 3,
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.onSurface,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ],
        ),
        actions: [
          GestureDetector(
            onTap: () {
              HapticFeedback.lightImpact();
              context.push('/refine');
            },
            child: Padding(
              padding: const EdgeInsets.only(right: 16.0),
              child: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Theme.of(context).brightness == Brightness.dark 
                      ? const Color(0xFF2B2B2B) 
                      : AppTheme.lightGray,
                  shape: BoxShape.circle,
                ),
                child: Transform.rotate(
                  angle: -0.5,
                  child: const Icon(Icons.auto_fix_high, size: 22),
                ),
              ),
            ),
          ),
        ],
      ),
      body: Stack(
        children: [
          _buildPinGrid(homeState, ref),
          
          // Custom Reload Dots Icon - Shows during pull AND loading
          Positioned(
            top: 25, // Lowered slightly so it's not hidden by status bar during pull
            left: 0,
            right: 0,
            child: AnimatedOpacity(
              duration: const Duration(milliseconds: 200),
              opacity: (homeState.isLoading || _isPulling) ? 1.0 : 0.0,
              child: RotationTransition(
                turns: _dotsAnimation,
                child: _buildDotsLoader(),
              ),
            ),
          ),

          // "Update your ideas" Pill
          // Only show if not currently loading (to avoid overlap)
          AnimatedPositioned(
            duration: const Duration(milliseconds: 300),
            top: (_showUpdatePill && !homeState.isLoading) ? 10 : -60,
            left: 0,
            right: 0,
            child: AnimatedOpacity(
              duration: const Duration(milliseconds: 300),
              opacity: (_showUpdatePill && !homeState.isLoading) ? 1.0 : 0.0,
              child: Center(child: _buildUpdatePill()),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPinGrid(HomeState homeState, WidgetRef ref) {
    if (homeState.isLoading && homeState.pins.isEmpty) {
      return const Center(child: CircularProgressIndicator(color: AppTheme.pinterestRed));
    }

    if (homeState.error != null && homeState.pins.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline, color: AppTheme.pinterestRed, size: 48),
            const SizedBox(height: 16),
            Text(
              'Error loading Pins',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            Text(
              homeState.error!,
              textAlign: TextAlign.center,
              style: const TextStyle(color: AppTheme.darkGray),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () => ref.read(homeProvider.notifier).fetchPins(refresh: true),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.pinterestRed,
                foregroundColor: Colors.white,
              ),
              child: const Text('Try Again'),
            ),
          ],
        ),
      );
    }

    return RefreshIndicator(
      color: Colors.transparent,
      backgroundColor: Colors.transparent,
      onRefresh: () async {
        HapticFeedback.mediumImpact();
        await ref.read(homeProvider.notifier).fetchPins(refresh: true);
      },
      child: MasonryGridView.count(
        controller: _scrollController,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        crossAxisCount: 2,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        itemCount: homeState.pins.length,
        itemBuilder: (context, index) {
          final pin = homeState.pins[index];
          // Infinite scroll trigger
          if (index == homeState.pins.length - 1) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              ref.read(homeProvider.notifier).loadMore();
            });
          }
          return PinCard(
            pin: pin,
            heroTagPrefix: 'home_',
            onTap: () => context.push('/pin/${pin.id}'),
          );
        },
      ),
    );
  }

  Widget _buildUpdatePill() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.black,
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.3),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: const Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.tune, color: Colors.white, size: 18),
          SizedBox(width: 8),
          Text(
            'Update your ideas',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w600,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDotsLoader() {
    return Center(
      child: Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          color: Colors.black.withOpacity(0.2),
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
