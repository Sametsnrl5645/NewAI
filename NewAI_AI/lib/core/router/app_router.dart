import 'package:go_router/go_router.dart';
import 'package:newai_ai/features/chat/ai_chat_screen.dart';
import 'package:newai_ai/features/voice/voice_screen.dart';
import 'package:newai_ai/features/owner/owner_dashboard.dart';
import 'package:newai_ai/features/auth/login_screen.dart';

final goRouter = GoRouter(
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => AIChatScreen(),
    ),
    GoRoute(
      path: '/chat',
      builder: (context, state) => AIChatScreen(),
    ),
    GoRoute(
      path: '/voice',
      builder: (context, state) => VoiceScreen(),
    ),
    GoRoute(
      path: '/owner',
      builder: (context, state) => OwnerDashboard(),
    ),
    GoRoute(
      path: '/login',
      builder: (context, state) => LoginScreen(),
    ),
  ],
);