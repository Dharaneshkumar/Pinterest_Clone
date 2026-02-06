import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import '../../features/home/ui/home_screen.dart';
import '../../features/search/ui/search_screen.dart';
import '../../features/create/ui/create_screen.dart';
import '../../features/notifications/ui/notifications_screen.dart';
import '../../features/notifications/ui/messages_screen.dart';
import '../../features/notifications/ui/new_message_screen.dart';
import '../../features/profile/ui/profile_screen.dart';
import '../../features/profile/ui/settings_screen.dart';
import '../../features/profile/ui/account_management_screen.dart';
import '../../features/profile/ui/view_profile_screen.dart';
import '../../features/profile/ui/profile_visibility_screen.dart';
import '../../features/profile/ui/claimed_accounts_screen.dart';
import '../../features/profile/ui/social_permissions_screen.dart';
import '../../features/profile/ui/manage_notifications_screen.dart';
import '../../features/profile/ui/privacy_and_data_screen.dart';
import '../../features/profile/ui/reports_and_violations_screen.dart';
import '../../features/profile/ui/add_account_screen.dart';
import '../../features/profile/ui/security_screen.dart';
import '../../features/profile/ui/about_screen.dart';
import '../../features/profile/ui/edit_profile_screen.dart';
import '../../features/pin_detail/ui/pin_detail_screen.dart';
import '../../features/auth/presentation/pages/welcome_screen.dart';
import '../../features/refine/ui/refine_recommendations_screen.dart';
import '../../core/services/auth_service.dart';
import '../theme/app_theme.dart';
import '../../features/common/widgets/create_bottom_sheet.dart';

final GlobalKey<NavigatorState> _rootNavigatorKey = GlobalKey<NavigatorState>();

final routerProvider = Provider<GoRouter>((ref) {
  final authService = ref.watch(authServiceProvider);
  
  return GoRouter(
    initialLocation: '/',
    navigatorKey: _rootNavigatorKey,
    redirect: (context, state) {
      final isSignedIn = authService.isSignedIn;
      final isGoingToWelcome = state.matchedLocation == '/welcome';

      // If not signed in and not going to welcome, redirect to welcome
      if (!isSignedIn && !isGoingToWelcome) {
        return '/welcome';
      }

      // If signed in and going to welcome, redirect to home
      if (isSignedIn && isGoingToWelcome) {
        return '/';
      }

      return null;
    },
    routes: [
    // Welcome/Auth Route
    GoRoute(
      path: '/welcome',
      parentNavigatorKey: _rootNavigatorKey,
      pageBuilder: (context, state) => CustomTransitionPage(
        key: state.pageKey,
        child: const WelcomeScreen(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(
            opacity: animation,
            child: child,
          );
        },
      ),
    ),
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) {
        return MainScaffold(navigationShell: navigationShell);
      },
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/',
              pageBuilder: (context, state) => CustomTransitionPage(
                key: state.pageKey,
                child: const HomeScreen(),
                transitionsBuilder: (context, animation, secondaryAnimation, child) {
                  const begin = Offset(0.0, 1.0);
                  const end = Offset.zero;
                  const curve = Curves.easeOutCubic;
                  var tween = Tween(begin: begin, end: end).chain(CurveTween(curve: curve));
                  return SlideTransition(
                    position: animation.drive(tween),
                    child: child,
                  );
                },
              ),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/search',
              pageBuilder: (context, state) => NoTransitionPage(
                key: state.pageKey,
                child: const SearchScreen(),
              ),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/create',
              pageBuilder: (context, state) => NoTransitionPage(
                key: state.pageKey,
                child: const CreateScreen(),
              ),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/notifications',
              pageBuilder: (context, state) => NoTransitionPage(
                key: state.pageKey,
                child: const NotificationsScreen(),
              ),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/profile',
              pageBuilder: (context, state) => NoTransitionPage(
                key: state.pageKey,
                child: const ProfileScreen(),
              ),
            ),
          ],
        ),
      ],
    ),
    GoRoute(
      path: '/pin/:id',
      parentNavigatorKey: _rootNavigatorKey,
      builder: (context, state) {
        final pinId = state.pathParameters['id']!;
        return PinDetailScreen(pinId: pinId);
      },
    ),
    GoRoute(
      path: '/settings',
      parentNavigatorKey: _rootNavigatorKey,
      builder: (context, state) => const SettingsScreen(),
      routes: [
        GoRoute(
          path: 'account-management',
          parentNavigatorKey: _rootNavigatorKey,
          builder: (context, state) => const AccountManagementScreen(),
        ),
        GoRoute(
          path: 'profile-visibility',
          parentNavigatorKey: _rootNavigatorKey,
          builder: (context, state) => const ProfileVisibilityScreen(),
        ),
        GoRoute(
          path: 'claimed-accounts',
          parentNavigatorKey: _rootNavigatorKey,
          builder: (context, state) => const ClaimedAccountsScreen(),
        ),
        GoRoute(
          path: 'social-permissions',
          parentNavigatorKey: _rootNavigatorKey,
          builder: (context, state) => const SocialPermissionsScreen(),
        ),
        GoRoute(
          path: 'notifications',
          parentNavigatorKey: _rootNavigatorKey,
          builder: (context, state) => const ManageNotificationsScreen(),
        ),
        GoRoute(
          path: 'privacy-and-data',
          parentNavigatorKey: _rootNavigatorKey,
          builder: (context, state) => const PrivacyAndDataScreen(),
        ),
        GoRoute(
          path: 'reports-and-violations',
          parentNavigatorKey: _rootNavigatorKey,
          builder: (context, state) => const ReportsAndViolationsScreen(),
        ),
        GoRoute(
          path: 'add-account',
          parentNavigatorKey: _rootNavigatorKey,
          builder: (context, state) => const AddAccountScreen(),
        ),
        GoRoute(
          path: 'security',
          parentNavigatorKey: _rootNavigatorKey,
          builder: (context, state) => const SecurityScreen(),
        ),
        GoRoute(
          path: 'about',
          parentNavigatorKey: _rootNavigatorKey,
          builder: (context, state) => const AboutScreen(),
        ),
      ],
    ),
    GoRoute(
      path: '/profile/view',
      parentNavigatorKey: _rootNavigatorKey,
      builder: (context, state) => const ViewProfileScreen(),
    ),
    GoRoute(
      path: '/profile/edit',
      parentNavigatorKey: _rootNavigatorKey,
      builder: (context, state) => const EditProfileScreen(),
    ),
    GoRoute(
      path: '/refine',
      parentNavigatorKey: _rootNavigatorKey,
      builder: (context, state) => const RefineRecommendationsScreen(),
    ),
    GoRoute(
      path: '/messages',
      parentNavigatorKey: _rootNavigatorKey,
      builder: (context, state) => const MessagesScreen(),
    ),
    GoRoute(
      path: '/new-message',
      parentNavigatorKey: _rootNavigatorKey,
      builder: (context, state) => const NewMessageScreen(),
    ),
  ],
);
});

class MainScaffold extends StatelessWidget {
  final StatefulNavigationShell navigationShell;
  const MainScaffold({super.key, required this.navigationShell});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: PinterestBottomNavBar(navigationShell: navigationShell),
    );
  }
}

class PinterestBottomNavBar extends ConsumerWidget {
  final StatefulNavigationShell navigationShell;
  const PinterestBottomNavBar({super.key, required this.navigationShell});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      decoration: BoxDecoration(
        color: isDark ? AppTheme.pitchBlack : Colors.white,
        border: Border(
          top: BorderSide(
            color: isDark ? AppTheme.surfaceGray.withOpacity(0.3) : AppTheme.lightGray.withOpacity(0.5),
            width: 0.5,
          ),
        ),
      ),
      child: SafeArea(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _buildNavItem(context, 0, Icons.home_filled, Icons.home_outlined),
            _buildNavItem(context, 1, Icons.search, Icons.search_outlined),
            _buildCreateButton(context),
            _buildNavItem(context, 3, Icons.chat, Icons.chat_outlined),
            _buildProfileItem(context, ref, 4),
          ],
        ),
      ),
    );
  }

  Widget _buildNavItem(BuildContext context, int index, IconData selectedIcon, IconData unselectedIcon) {
    final isSelected = navigationShell.currentIndex == index;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return GestureDetector(
      onTap: () {
        HapticFeedback.mediumImpact();
        navigationShell.goBranch(index);
      },
      behavior: HitTestBehavior.opaque,
      child: TweenAnimationBuilder<double>(
        duration: const Duration(milliseconds: 200),
        tween: Tween(begin: 1.0, end: isSelected ? 1.1 : 1.0),
        builder: (context, value, child) {
          return Transform.scale(
            scale: value,
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Icon(
                isSelected ? selectedIcon : unselectedIcon,
                size: 28,
                color: isSelected 
                    ? (isDark ? Colors.white : AppTheme.black)
                    : AppTheme.darkGray,
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildCreateButton(BuildContext context) {
    return GestureDetector(
      onTap: () {
        HapticFeedback.mediumImpact();
        _showCreateOverlay(context);
      },
      child: const Padding(
        padding: EdgeInsets.all(8.0),
        child: Icon(Icons.add, size: 30, color: AppTheme.darkGray),
      ),
    );
  }

  Widget _buildProfileItem(BuildContext context, WidgetRef ref, int index) {
    final isSelected = navigationShell.currentIndex == index;
    final user = ref.watch(authServiceProvider).currentUser;
    final initials = user?.initials ?? 'U';

    return GestureDetector(
      onTap: () {
        HapticFeedback.mediumImpact();
        navigationShell.goBranch(index);
      },
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Container(
          width: 28,
          height: 28,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: isSelected ? Border.all(color: Colors.white, width: 2) : null,
          ),
          child: CircleAvatar(
            backgroundColor: AppTheme.pinterestRed,
            backgroundImage: user?.imageUrl != null ? NetworkImage(user!.imageUrl!) : null,
            child: user?.imageUrl == null 
                ? Text(initials, style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold))
                : null,
          ),
        ),
      ),
    );
  }

  void _showCreateOverlay(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => const CreateBottomSheet(),
    );
  }
}


