import 'package:app_isla_kappi/data/models/post_model.dart';
import 'package:app_isla_kappi/presentation/screens/characters/character_detail_Alliance.dart';
import 'package:app_isla_kappi/presentation/screens/characters/character_detail_Enemy.dart';
import 'package:app_isla_kappi/presentation/screens/community/post_detail_screen.dart';
import 'package:app_isla_kappi/presentation/screens/profile/profile_screen.dart';
import 'package:go_router/go_router.dart';
import '../presentation/screens/auth/login_screen.dart';
import '../presentation/screens/auth/register_screen.dart';
import '../presentation/screens/home/home_screen.dart';
import '../presentation/screens/story/story_screen.dart';
import '../presentation/screens/characters/characters_screen.dart';
import '../presentation/screens/community/community_screen.dart';
import '../presentation/screens/rewards/rewards_screen.dart';
import '../presentation/screens/splash/splash_screen.dart';

final appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(path: '/', builder: (context, state) => const SplashScreen()),
    GoRoute(path: '/login', builder: (context, state) => const LoginScreen()),
    GoRoute(path: '/register', builder: (context, state) => const RegisterScreen()),
    GoRoute(path: '/home', builder: (context, state) => const HomeScreen()),
    GoRoute(path: '/story', builder: (context, state) => const StoryScreen()),
    GoRoute(path: '/profile', builder: (context, state) => const ProfileScreen()),
    GoRoute(path: '/characters', builder: (context, state) => const CharactersScreen()),
    GoRoute(path: '/character_A', builder: (context, state) => const CharacterDetailAlliance()),
    GoRoute(path: '/character_B', builder: (context, state) => const CharacterDetailEnemy(),),
    GoRoute(path: '/community', builder: (context, state) => const CommunityScreen()),
    // GoRoute(path: '/rewards', builder: (context, state) => const RewardsScreen()),
    GoRoute(path: '/post/:id', builder: (context, state) {
      final post = state.extra as Post;
      return PostDetailScreen(post: post);
    }),
    GoRoute(path: '/rewards', builder: (context, state) => const RewardsScreen()),
  ],
);
