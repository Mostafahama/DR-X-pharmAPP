import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../presentation/screens/auth/login_screen.dart';
import '../../presentation/screens/home/home_shell.dart';
import '../../presentation/screens/requests/requests_screen.dart';
import '../../presentation/screens/dispense/dispense_screen.dart';
import '../../presentation/screens/activity/activity_screen.dart';
import '../../presentation/screens/chat/chat_screen.dart';
import '../../presentation/screens/chat/chat_detail_screen.dart';

// Route names
abstract final class Routes {
  static const String login = '/login';
  static const String home = '/';
  static const String requests = '/requests';
  static const String dispense = '/dispense';
  static const String activity = '/activity';
  static const String chat = '/chat';
  static const String chatDetail = '/chat/:id';
}

// Shell index mapping
const int _requestsIdx = 0;
const int _activityIdx = 1;
const int _dispenseIdx = 2;
const int _chatIdx = 3;

final _rootNavigatorKey = GlobalKey<NavigatorState>();
final _shellNavigatorKey = GlobalKey<NavigatorState>();

final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: Routes.login,
    debugLogDiagnostics: false,
    routes: [
      // Auth
      GoRoute(
        path: Routes.login,
        name: 'login',
        builder: (context, state) => const LoginScreen(),
      ),

      // Main shell with bottom nav
      ShellRoute(
        navigatorKey: _shellNavigatorKey,
        builder: (context, state, child) => HomeShell(child: child),
        routes: [
          GoRoute(
            path: Routes.requests,
            name: 'requests',
            builder: (context, state) => const RequestsScreen(),
          ),
          GoRoute(
            path: Routes.activity,
            name: 'activity',
            builder: (context, state) => const ActivityScreen(),
          ),
          GoRoute(
            path: Routes.dispense,
            name: 'dispense',
            builder: (context, state) => const DispenseScreen(),
          ),
          GoRoute(
            path: Routes.chat,
            name: 'chat',
            builder: (context, state) => const ChatScreen(),
            routes: [
              GoRoute(
                path: ':id',
                name: 'chatDetail',
                parentNavigatorKey: _rootNavigatorKey,
                builder: (context, state) {
                  final id = state.pathParameters['id'] ?? '';
                  return ChatDetailScreen(chatId: id);
                },
              ),
            ],
          ),
        ],
      ),
    ],
  );
});

/// Maps a path to its bottom nav index
int shellIndexFromPath(String path) {
  if (path.startsWith(Routes.activity)) return _activityIdx;
  if (path.startsWith(Routes.dispense)) return _dispenseIdx;
  if (path.startsWith(Routes.chat)) return _chatIdx;
  return _requestsIdx; // default
}

/// Maps a bottom nav index to a route path
String shellPathFromIndex(int index) {
  switch (index) {
    case _activityIdx: return Routes.activity;
    case _dispenseIdx: return Routes.dispense;
    case _chatIdx: return Routes.chat;
    default: return Routes.requests;
  }
}
