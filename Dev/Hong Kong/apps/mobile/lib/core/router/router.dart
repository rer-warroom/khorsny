import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/providers/auth_provider.dart';
import '../../features/auth/auth_screen.dart';
import '../../features/home/home_screen.dart';
import '../../features/deals/deals_screen.dart';
import '../../features/deals/deal_detail_screen.dart';
import '../../features/deals/cart_screen.dart';
import '../../features/messages/chat_screen.dart';
import '../../features/messages/messages_screen.dart';
import '../../features/profile/profile_screen.dart';
import '../../features/kyc_upload/kyc_upload_screen.dart';
import '../../features/seller/create_deal_screen.dart';
import '../../features/seller/seller_dashboard.dart';
import '../../features/deals/search_screen.dart';
import '../../features/orders/orders_screen.dart';

final routerProvider = Provider<GoRouter>((ref) {
  final authState = ref.watch(authProvider);

  return GoRouter(
    initialLocation: '/',
    redirect: (context, state) {
      final isAuth = authState.status == AuthStatus.authenticated;
      final isLoginRoute = state.matchedLocation == '/login';
      final isUnknown = authState.status == AuthStatus.unknown;

      if (isUnknown) return null;
      if (!isAuth && !isLoginRoute) return '/login';
      if (isAuth && isLoginRoute) return '/';
      return null;
    },
    routes: [
      GoRoute(path: '/login', name: 'login', builder: (context, state) => const AuthScreen()),
      ShellRoute(
        builder: (context, state, child) => AppShell(child: child),
        routes: [
          GoRoute(path: '/', name: 'home', builder: (context, state) => const HomeScreen()),
          GoRoute(path: '/deals', name: 'deals',builder: (context, state) => const DealsScreen()),
          GoRoute(path: '/deals/:slug', name: 'deal-detail', builder: (context, state) => DealDetailScreen(slug: state.pathParameters['slug']!)),
          GoRoute(path: '/cart', name: 'cart', builder: (context, state) => const CartScreen()),
          GoRoute(path: '/messages', name: 'messages', builder: (context, state) => const MessagesScreen()),
          GoRoute(path: '/messages/:id', name: 'chat', builder: (context, state) {
            final extra = state.extra as Map<String, String>?;
            return ChatScreen(conversationId: state.pathParameters['id']!, sellerName: extra?['sellerName'] ?? '');
          }),
          GoRoute(path: '/profile', name: 'profile', builder: (context, state) => const ProfileScreen()),
          GoRoute(path: '/kyc-upload', name: 'kyc_upload', builder: (context, state) => const KycUploadScreen()),
          GoRoute(path: '/seller/dashboard', name: 'seller-dashboard', builder: (context, state) => const SellerDashboardScreen()),
          GoRoute(path: '/seller/create-deal', name: 'create-deal', builder: (context, state) => const CreateDealScreen()),
          GoRoute(path: '/search', name: 'search', builder: (context, state) => const SearchScreen()),
          GoRoute(path: '/orders', name: 'orders', builder: (context, state) => const OrdersListScreen()),
        ],
      ),
    ],
  );
});

class AppShell extends StatelessWidget {
  final Widget child;
  const AppShell({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: child,
      bottomNavigationBar: NavigationBar(
        selectedIndex: _calculateSelectedIndex(context),
        onDestinationSelected: (index) => _onItemTapped(index, context),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'Accueil'),
          NavigationDestination(icon: Icon(Icons.category_outlined), selectedIcon: Icon(Icons.category), label: 'Deals'),
          NavigationDestination(icon: Icon(Icons.chat_outlined), selectedIcon: Icon(Icons.chat), label: 'Messages'),
          NavigationDestination(icon: Icon(Icons.person_outlined), selectedIcon: Icon(Icons.person), label: 'Profil'),
        ],
      ),
    );
  }

  int _calculateSelectedIndex(BuildContext context) {
    final location = GoRouterState.of(context).uri.path;
    if (location.startsWith('/deals')) return 1;
    if (location.startsWith('/messages')) return 2;
    if (location.startsWith('/profile')) return 3;
    return 0;
  }

  void _onItemTapped(int index, BuildContext context) {
    switch (index) {
      case 0: context.go('/');
      case 1: context.go('/deals');
      case 2: context.go('/messages');
      case 3: context.go('/profile');
    }
  }
}
