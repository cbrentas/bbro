import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'features/history/presentation/sessions_list_screen.dart';
import 'features/history/presentation/session_statistics_screen.dart';
import 'features/home/presentation/home_screen.dart';
import 'features/limit_tracking/data/models/limit_project.dart';
import 'features/limit_tracking/presentation/limit_project_detail_screen.dart';
import 'features/limit_tracking/presentation/limit_projects_list_screen.dart';
import 'features/tracker/data/models/session.dart';
import 'features/tracker/presentation/tracker_screen.dart';
import 'features/session/presentation/active_session_screen.dart';
import 'features/max_hang/presentation/max_hang_screen.dart';

class BbroApp extends StatelessWidget {
  BbroApp({super.key});

  final _router = GoRouter(
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => const HomeScreen(),
      ),
      GoRoute(
        path: '/tracker',
        builder: (context, state) => const TrackerScreen(),
      ),
      GoRoute(
        path: '/history',
        builder: (context, state) => const SessionsListScreen(),
      ),
      GoRoute(
        path: '/stats',
        builder: (context, state) {
          final session = state.extra as Session;
          return SessionStatisticsScreen(session: session);
        },
      ),
      GoRoute(
        path: '/limit',
        builder: (context, state) => const LimitProjectsListScreen(),
      ),
      GoRoute(
        path: '/limit/detail',
        builder: (context, state) {
          final project = state.extra as LimitProject;
          return LimitProjectDetailScreen(project: project);
        },
      ),
      GoRoute(
        path: '/volume',
        builder: (context, state) => const ActiveSessionScreen(),
      ),
      GoRoute(
        path: '/max_hang',
        builder: (context, state) => const MaxHangScreen(),
      ),
    ],
  );

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Bouldering Tracker',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF0F172A), // Slate 900
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFF22D3EE), // Cyan 400
          onPrimary: Colors.black,
          secondary: Color(0xFFF472B6), // Pink 400
          onSecondary: Colors.black,
          surface: Color(0xFF1E293B), // Slate 800
          onSurface: Colors.white,
          primaryContainer: Color(0xFF22D3EE),
          onPrimaryContainer: Colors.black,
        ),
        useMaterial3: true,
        fontFamily: 'Roboto', // Default, but good to be explicit
        cardTheme: CardThemeData(
          color: const Color(0xFF1E293B),
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF22D3EE),
            foregroundColor: Colors.black,
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
            textStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
        ),
        filledButtonTheme: FilledButtonThemeData(
          style: FilledButton.styleFrom(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
            textStyle: const TextStyle(fontWeight: FontWeight.bold),
          ),
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF0F172A),
          elevation: 0,
          centerTitle: true,
          titleTextStyle: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w900,
            color: Colors.white,
          ),
        ),
      ),
      routerConfig: _router,
    );
  }
}
