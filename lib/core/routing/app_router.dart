import 'package:go_router/go_router.dart';

import '../../auth/screens/login_screen.dart';
import '../../auth/screens/otp_screen.dart';
import '../../chat/screens/chat_screen.dart';
import '../../chat/screens/new_chat_screen.dart';
import '../../onboarding/screens/onboarding_screen.dart';
import '../../presentation/screens/edit_profile_screen.dart';
import '../../presentation/screens/home_screen.dart';

class AppRouter {
  static final router = GoRouter(
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => const OnboardingScreen(),
      ),
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: '/otp',
        builder: (context, state) {
          final verificationId = state.extra as String;
          return OTPScreen(verificationId: verificationId);
        },
      ),
      GoRoute(
        path: '/home',
        builder: (context, state) => const HomeScreen(),
      ),
      GoRoute(
        path: '/chat/:chatRoomId',
        builder: (context, state) {
          final chatRoomId = state.pathParameters['chatRoomId']!;
          return ChatScreen(chatRoomId: chatRoomId);
        },
      ),
      GoRoute(
        path: '/new_chat',
        builder: (context, state) => const NewChatScreen(),
      ),
      GoRoute(
        path: '/profile/edit',
        builder: (context, state) => const EditProfileScreen(),
      ),
    ],
  );
}
