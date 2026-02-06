import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/services/auth_service.dart';
import '../../../../core/router/app_router.dart';

class WelcomeScreen extends ConsumerStatefulWidget {
  const WelcomeScreen({super.key});

  @override
  ConsumerState<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends ConsumerState<WelcomeScreen>
    with TickerProviderStateMixin {
  final _emailController = TextEditingController();
  late AnimationController _controller;
  late AnimationController _entryController;

  late Animation<double> _entryFade;
  late Animation<Offset> _entrySlide;
  late Animation<double> _scale1;
  late Animation<double> _scale2;
  late Animation<double> _scale3;
  late Animation<double> _scale4;
  late Animation<double> _scale5;
  late Animation<double> _scale6;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 6),
    );

    _entryController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    );

    _entryFade = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(
        parent: _entryController,
        curve: Curves.easeIn,
      ),
    );

    _entrySlide = Tween<Offset>(
      begin: const Offset(0, 0.4),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _entryController,
        curve: Curves.easeOutQuart,
      ),
    );

    _scale1 = Tween<double>(begin: 1.0, end: 1.12).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOutSine),
    );
    _scale2 = Tween<double>(begin: 1.0, end: 1.08).animate(
      CurvedAnimation(
          parent: _controller,
          curve: const Interval(0.1, 1.0, curve: Curves.easeInOutSine)),
    );
    _scale3 = Tween<double>(begin: 1.0, end: 1.15).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOutSine),
    );
    _scale4 = Tween<double>(begin: 1.0, end: 1.14).animate(
      CurvedAnimation(
          parent: _controller,
          curve: const Interval(0.05, 1.0, curve: Curves.easeInOutSine)),
    );
    _scale5 = Tween<double>(begin: 1.0, end: 1.10).animate(
      CurvedAnimation(
          parent: _controller,
          curve: const Interval(0.15, 1.0, curve: Curves.easeInOutSine)),
    );
    _scale6 = Tween<double>(begin: 1.0, end: 1.09).animate(
      CurvedAnimation(
          parent: _controller,
          curve: const Interval(0.08, 1.0, curve: Curves.easeInOutSine)),
    );

    _controller.repeat(reverse: true);
    _entryController.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    _entryController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  Future<void> _handleGoogleSignIn() async {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => const Center(
        child: CircularProgressIndicator(
          color: AppTheme.pinterestRed,
        ),
      ),
    );

    await Future.delayed(const Duration(seconds: 1));

    if (mounted) {
      Navigator.pop(context);
      
      final authService = ref.read(authServiceProvider);
      await authService.signIn(UserProfile(
        email: "user@example.com",
        firstName: "Guest",
        lastName: "User",
        imageUrl: null,
        username: "guest_user",
      ));

      ref.invalidate(routerProvider);
      context.go('/');
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: FadeTransition(
          opacity: _entryFade,
          child: SlideTransition(
            position: _entrySlide,
            child: SingleChildScrollView(
              child: Column(
                children: [
                  SizedBox(
                    height: size.height * 0.30,
                    child: _buildImageGrid(),
                  ),
                  const SizedBox(height: 80),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 32),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const SizedBox(height: 4),
                        const CircleAvatar(
                          radius: 24,
                          backgroundColor: AppTheme.pinterestRed,
                          child: Icon(
                            FontAwesomeIcons.pinterestP,
                            color: Colors.white,
                            size: 26,
                          ),
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          'Create a life\nyou love',
                          style: TextStyle(
                            fontSize: 30,
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                            height: 1.1,
                            letterSpacing: -0.8,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 16),
                        Container(
                          decoration: BoxDecoration(
                            color: Colors.black,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: Colors.grey[800]!,
                              width: 1.5,
                            ),
                          ),
                          child: TextField(
                            controller: _emailController,
                            textAlign: TextAlign.left,
                            style: const TextStyle(
                              color: Colors.white, 
                              fontSize: 16,
                            ),
                            decoration: InputDecoration(
                              hintText: 'Email address',
                              hintStyle: TextStyle(
                                color: Colors.grey[600],
                                fontSize: 16,
                              ),
                              border: InputBorder.none,
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 14,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),
                        SizedBox(
                          width: double.infinity,
                          height: 48,
                          child: ElevatedButton(
                            onPressed: _handleGoogleSignIn,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF33312E),
                              foregroundColor: Colors.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              elevation: 0,
                            ),
                            child: const Text(
                              'Continue',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),
                        SizedBox(
                          width: double.infinity,
                          height: 48,
                          child: OutlinedButton(
                            onPressed: _handleGoogleSignIn,
                            style: OutlinedButton.styleFrom(
                              backgroundColor: Colors.transparent,
                              foregroundColor: Colors.white,
                              side: BorderSide(
                                color: Colors.grey[400]!,
                                width: 1.2,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(24),
                              ),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Image.network(
                                  'https://upload.wikimedia.org/wikipedia/commons/thumb/c/c1/Google_%22G%22_logo.svg/1200px-Google_%22G%22_logo.svg.png',
                                  width: 18,
                                  height: 18,
                                  errorBuilder: (context, error, stackTrace) {
                                    return const FaIcon(
                                      FontAwesomeIcons.google,
                                      size: 16,
                                      color: Colors.white,
                                    );
                                  },
                                ),
                                const SizedBox(width: 12),
                                const Text(
                                  'Continue with Google',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 20),
                        const Text(
                          'Facebook login is no longer available.',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.white,
                            height: 1.4,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        GestureDetector(
                          onTap: _handleGoogleSignIn,
                          child: const Text(
                            'Recover your account',
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.white,
                              fontWeight: FontWeight.w800,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                        const SizedBox(height: 32),
                        Padding(
                          padding: const EdgeInsets.only(bottom: 20),
                          child: RichText(
                            textAlign: TextAlign.center,
                            text: TextSpan(
                              style: const TextStyle(
                                fontSize: 11,
                                color: Colors.white70,
                                height: 1.4,
                              ),
                              children: [
                                const TextSpan(
                                  text: 'By continuing, you agree to Pinterest\'s ',
                                ),
                                TextSpan(
                                  text: 'Terms of Service',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w900,
                                    color: Colors.white,
                                    decoration: TextDecoration.underline,
                                  ),
                                ),
                                const TextSpan(
                                  text: ' and acknowledge that you\'ve read our ',
                                ),
                                TextSpan(
                                  text: 'Privacy Policy',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w900,
                                    color: Colors.white,
                                    decoration: TextDecoration.underline,
                                  ),
                                ),
                                const TextSpan(
                                  text: '. ',
                                ),
                                TextSpan(
                                  text: 'Notice at collection',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w900,
                                    color: Colors.white,
                                    decoration: TextDecoration.underline,
                                  ),
                                ),
                                const TextSpan(text: '.'),
                              ],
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
      ),
    );
  }

  Widget _buildImageGrid() {
    return LayoutBuilder(
      builder: (context, constraints) {
        final containerWidth = constraints.maxWidth;
        final containerHeight = constraints.maxHeight;

        // Image 1: Top-left (Interior/bathroom) - Half visible, cut off at top
        const img1W = 110.0;
        const img1H = 110.0;
        final img1Top = -55.0; // Half cut off
        final img1Left = 0.0;

        // Image 2: Bottom-left (Food/dessert) - Fully visible
        const img2W = 100.0;
        const img2H = 120.0;
        final img2Top = containerHeight * 0.60;
        final img2Left = 0.0;

        // Image 3: Center (Fashion/dress) - Large prominent, fully visible
        const img3W = 180.0;
        const img3H = 240.0;
        final img3Top = containerHeight * 0.12;
        final img3Left = (containerWidth - img3W) / 2;

        // Image 4: Middle-right (Portrait/face) - Partially visible
        const img4W = 110.0;
        const img4H = 130.0;
        final img4Top = containerHeight * 0.3;
        final img4Left = containerWidth - 125.0; // Partially off right edge

        // Image 5: Bottom-right (Beach chair) - Partially behind center image
        const img5W = 100.0;
        const img5H = 100.0;
        final img5Top = containerHeight * 0.99;
        final img5Left = containerWidth - 65.0;

        // Image 6: Top-right corner - Very small, barely visible
        const img6W = 80.0;
        const img6H = 80.0;
        final img6Top = -100.0; // More cut off at top (moved up)
        final img6Left = containerWidth - 85.0; // More to the left

        return Stack(
          clipBehavior: Clip.none,
          children: [
            // Render images in order: back to front
            // Image 5 first (behind center)
            Positioned(
              left: img5Left,
              top: img5Top,
              child: _buildZoomImageCard(
                img5W,
                img5H,
                Colors.grey[800]!,
                'https://images.unsplash.com/photo-1596461404969-9ae70f2830c1?q=80&w=300&auto=format&fit=crop',
                _scale5,
              ),
            ),
            // Other background images
            Positioned(
              left: img1Left,
              top: img1Top,
              child: _buildZoomImageCard(
                img1W,
                img1H,
                Colors.grey[800]!,
                'https://images.unsplash.com/photo-1586023492125-27b2c045efd7?q=80&w=300&auto=format&fit=crop',
                _scale1,
              ),
            ),
            Positioned(
              left: img2Left,
              top: img2Top,
              child: _buildZoomImageCard(
                img2W,
                img2H,
                Colors.grey[800]!,
                'https://images.unsplash.com/photo-1565958011703-44f9829ba187?q=80&w=300&auto=format&fit=crop',
                _scale2,
              ),
            ),
            Positioned(
              left: img4Left,
              top: img4Top,
              child: _buildZoomImageCard(
                img4W,
                img4H,
                Colors.grey[800]!,
                'https://images.unsplash.com/photo-1522335789203-aabd1fc54bc9?q=80&w=300&auto=format&fit=crop',
                _scale4,
              ),
            ),
            // Image 6: Top-right corner
            Positioned(
              left: img6Left,
              top: img6Top,
              child: _buildZoomImageCard(
                img6W,
                img6H,
                Colors.grey[800]!,
                'https://images.unsplash.com/photo-1618336753974-aae8e04506aa?q=80&w=300&auto=format&fit=crop',
                _scale6,
              ),
            ),
            // Center image last (on top)
            Positioned(
              left: img3Left,
              top: img3Top,
              child: _buildZoomImageCard(
                img3W,
                img3H,
                Colors.grey[800]!,
                'https://images.unsplash.com/photo-1515886657613-9f3515b0c78f?q=80&w=400&auto=format&fit=crop',
                _scale3,
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildZoomImageCard(
      double width,
      double height,
      Color color,
      String imageUrl,
      Animation<double> scaleAnimation,
      ) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Transform.scale(
          scale: scaleAnimation.value,
          child: Container(
            width: width,
            height: height,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(16),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.network(
                imageUrl,
                fit: BoxFit.cover,
                loadingBuilder: (context, child, loadingProgress) {
                  if (loadingProgress == null) return child;
                  return Container(
                    color: color.withOpacity(0.3),
                    child: Center(
                      child: CircularProgressIndicator(
                        value: loadingProgress.expectedTotalBytes != null
                            ? loadingProgress.cumulativeBytesLoaded /
                            loadingProgress.expectedTotalBytes!
                            : null,
                        color: Colors.white.withOpacity(0.5),
                        strokeWidth: 2,
                      ),
                    ),
                  );
                },
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    color: color.withOpacity(0.3),
                    child: const Icon(
                      Icons.broken_image,
                      color: Colors.white54,
                    ),
                  );
                },
              ),
            ),
          ),
        );
      },
    );
  }
}