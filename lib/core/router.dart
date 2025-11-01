
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:flutter/material.dart';
import '../features/auth/welcome_screen.dart';
import '../features/auth/login_screen.dart';
import '../features/auth/register_screen.dart';
import '../features/auth/pick_location_screen.dart';
import '../features/home/home_shell.dart';
import '../features/items/item_list_screen.dart';
import '../features/items/item_detail_screen.dart';
import '../features/items/item_form_screen.dart';
import '../features/chat/chat_list_screen.dart';
import '../features/chat/chat_thread_screen.dart';
import '../features/requests/requests_screen.dart';
import '../features/profile/my_profile_screen.dart';
import '../features/user/profile_view_screen.dart';

CustomTransitionPage<T> _fade<T>({required Widget child}) => CustomTransitionPage<T>(
  child: child,
  transitionsBuilder: (c, a, s, child) => FadeTransition(opacity: a, child: child),
);

final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/welcome',
    routes: [
      GoRoute(path: '/welcome', pageBuilder: (_, __) => _fade(child: const WelcomeScreen())),
      GoRoute(path: '/login', pageBuilder: (_, __) => _fade(child: const LoginScreen())),
      GoRoute(path: '/register', pageBuilder: (_, __) => _fade(child: const RegisterScreen())),
      GoRoute(path: '/pick-location', pageBuilder: (_, __) => _fade(child: const PickLocationScreen())),
      StatefulShellRoute.indexedStack(
        builder: (_, __, shell) => HomeShell(navigationShell: shell),
        branches: [
          StatefulShellBranch(routes: [GoRoute(path: '/feed', pageBuilder: (_, __) => _fade(child: const ItemListScreen()))]),
          StatefulShellBranch(routes: [GoRoute(path: '/requests', pageBuilder: (_, __) => _fade(child: const RequestsScreen()))]),
          StatefulShellBranch(routes: [GoRoute(path: '/chat', pageBuilder: (_, __) => _fade(child: const ChatListScreen()))]),
          StatefulShellBranch(routes: [GoRoute(path: '/profile', pageBuilder: (_, __) => _fade(child: const MyProfileScreen()))]),
        ],
      ),
      GoRoute(path: '/item/:id', pageBuilder: (_, s) => _fade(child: ItemDetailScreen(id: s.pathParameters['id']!))),
      GoRoute(path: '/item/new', pageBuilder: (_, __) => _fade(child: const ItemFormScreen())),
      GoRoute(path: '/item/:id/edit', pageBuilder: (_, s) => _fade(child: ItemFormScreen(id: s.pathParameters['id']!))),
      GoRoute(path: '/chat/:threadId', pageBuilder: (_, s) => _fade(child: ChatThreadScreen(threadId: s.pathParameters['threadId']!))),
      GoRoute(path: '/user/:uid', pageBuilder: (_, s) => _fade(child: ProfileViewScreen(uid: s.pathParameters['uid']!))),
    ],
  );
});
