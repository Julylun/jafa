import 'package:go_router/go_router.dart';
import 'package:jafa_multiplatform/features/diagram/presentation/pages/diagram_screen.dart';
import 'package:jafa_multiplatform/features/home/presentations/pages/home_screen.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(path: '/', builder: (context, state) => const HomeScreen()),
      GoRoute(path: '/family', builder: (context, state) => const DiagramScreen()),
    ],
  );
}
