import 'package:go_router/go_router.dart';

import '../../features/chat/presentation/pages/chat_page.dart';
import '../../features/knowledge/presentation/pages/knowledge_page.dart';
import '../../features/home/presentation/pages/home_page.dart';
import '../../features/memory/presentation/pages/memory_page.dart';

class AppRouter {
  AppRouter._();

  static final router = GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => const HomePage(),
      ),
      GoRoute(
        path: '/chat',
        builder: (context, state) => const ChatPage(),
      ),
      GoRoute(
        path: '/memory',
        builder: (context, state) => const MemoryPage(),
      ),
      GoRoute(
        path: '/knowledge',
        builder: (context, state) => const KnowledgePage(),
      ),
    ],
  );
}