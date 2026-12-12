import 'package:go_router/go_router.dart';
import 'package:juego_parejas/ui/screen/juego_screen.dart';
import 'package:juego_parejas/ui/screen/mas_screen.dart';
import 'package:juego_parejas/ui/screen/onboarding_screen.dart';
import 'package:juego_parejas/ui/screen/principal_screen.dart';
import 'package:juego_parejas/ui/screen/ranking_screen.dart';

final appRouter = GoRouter(
  initialLocation: '/tutorial',
  routes: [
    GoRoute(path: '/principal',
    builder: (context, state) => const PrincipalScreen(),),
    GoRoute(path: '/juego',
    builder: (context, state) => JuegoScreen(),),
    GoRoute(path: '/mas',
    builder: (context, state) => const MasScreen(),),
    GoRoute(path: '/ranking',
    builder: (context, state) => const RankingScreen(),),
    GoRoute(path: '/tutorial',
    builder: (context, state) => OnboardingScreen(),),
  ]
);