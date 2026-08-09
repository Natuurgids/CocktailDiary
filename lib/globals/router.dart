import 'package:go_router/go_router.dart';
import 'package:cocktails/pages/splash_screen.dart';
import 'package:cocktails/pages/home_page.dart';
import 'package:nowa_runtime/nowa_runtime.dart';

@NowaGenerated()
final GoRouter appRouter = GoRouter(
  initialLocation: '/splash',
  routes: [
    GoRoute(path: '/splash', builder: (context, state) => const SplashScreen()),
    GoRoute(path: '/home-page', builder: (context, state) => const HomePage()),
  ],
);
