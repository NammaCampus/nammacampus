import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/auth/data/auth_repository.dart';
import '../../features/auth/presentation/consent_gate_screen.dart';
import '../../features/auth/presentation/login_screen.dart';
import '../../features/auth/presentation/splash_screen.dart';
import '../../features/documents/presentation/home_screen.dart';
import '../../features/documents/presentation/pdf_viewer_screen.dart';
import '../../features/documents/presentation/settings_screen.dart';
import '../../features/onboarding/presentation/onboarding_screen.dart';

class RouterNotifier extends ChangeNotifier {
  final Ref _ref;

  RouterNotifier(this._ref) {
    _ref.listen(authStateChangesProvider, (previous, next) => notifyListeners());
    _ref.listen(currentUserProfileProvider, (previous, next) => notifyListeners());
  }
}

final routerNotifierProvider = Provider<RouterNotifier>((ref) {
  return RouterNotifier(ref);
});

final appRouterProvider = Provider<GoRouter>((ref) {
  final routerNotifier = ref.watch(routerNotifierProvider);

  return GoRouter(
    initialLocation: '/splash',
    refreshListenable: routerNotifier,
    redirect: (BuildContext context, GoRouterState state) {
      final authAsync = ref.read(authStateChangesProvider);
      final profileAsync = ref.read(currentUserProfileProvider);

      // 1. Initial loading state (handled by /splash)
      if (authAsync.isLoading) {
        return state.matchedLocation == '/splash' ? null : '/splash';
      }

      final user = authAsync.valueOrNull;
      final isLoggingIn = state.matchedLocation == '/login';
      final isConsentGate = state.matchedLocation == '/consent_gate';
      final isSplash = state.matchedLocation == '/splash';

      // 2. If user is NOT logged in and not on /consent_gate or /login -> redirect to /consent_gate
      if (user == null) {
        if (isConsentGate || isLoggingIn) {
          return null;
        }
        return '/consent_gate';
      }

      // User IS logged in: check profile loading state
      if (profileAsync.isLoading) {
        return isSplash ? null : '/splash';
      }

      final profile = profileAsync.valueOrNull;
      final hasUniversity =
          profile != null && profile.universityId.trim().isNotEmpty;
      final isOnboarding = state.matchedLocation == '/onboarding';

      // 3. If user is logged in, but their Firestore document lacks a universityId -> redirect to /onboarding
      if (!hasUniversity) {
        if (isOnboarding) {
          return null;
        }
        return '/onboarding';
      }

      // 4. If user is logged in AND has a universityId -> redirect to /home (if on auth/splash/onboarding flow)
      if (hasUniversity) {
        if (isSplash || isConsentGate || isLoggingIn || isOnboarding) {
          return '/home';
        }
      }

      return null;
    },
    routes: [
      GoRoute(
        path: '/splash',
        builder: (BuildContext context, GoRouterState state) =>
            const SplashScreen(),
      ),
      GoRoute(
        path: '/consent_gate',
        builder: (BuildContext context, GoRouterState state) =>
            const ConsentGateScreen(),
      ),
      GoRoute(
        path: '/login',
        builder: (BuildContext context, GoRouterState state) =>
            const LoginScreen(),
      ),
      GoRoute(
        path: '/onboarding',
        builder: (BuildContext context, GoRouterState state) =>
            const OnboardingScreen(),
      ),
      GoRoute(
        path: '/home',
        builder: (BuildContext context, GoRouterState state) =>
            const HomeScreen(),
      ),
      GoRoute(
        path: '/pdf_viewer',
        builder: (BuildContext context, GoRouterState state) {
          if (state.extra is Map<String, dynamic>) {
            final map = state.extra as Map<String, dynamic>;
            final pdfUrl = (map['pdfUrl'] as String?) ?? '';
            final title = (map['title'] as String?) ?? 'Document Viewer';
            return PdfViewerScreen(pdfUrl: pdfUrl, documentTitle: title);
          } else if (state.extra is String) {
            final pdfUrl = state.extra as String;
            return PdfViewerScreen(pdfUrl: pdfUrl);
          }
          return const PdfViewerScreen(pdfUrl: '');
        },
      ),
      GoRoute(
        path: '/settings',
        builder: (BuildContext context, GoRouterState state) =>
            const SettingsScreen(),
      ),
    ],
  );
});
