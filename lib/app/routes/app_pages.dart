import 'package:get/get.dart';
import '../views/auth/login_view.dart';
import '../views/auth/register_view.dart';
import '../views/auth/splash_view.dart';
import '../views/onboarding/onboarding_view.dart';
import '../views/home/home_view.dart';
import '../views/teams/teams_view.dart';
import '../views/teams/team_detail_view.dart';
import '../views/teams/athlete_detail_view.dart';
import '../views/live_stream/live_stream_view.dart';
import '../views/betting/betting_view.dart';
import '../views/profile/profile_view.dart';
import '../views/leaderboard/leaderboard_view.dart';
import '../views/wallet/wallet_view.dart';
import '../views/settings/settings_view.dart';
import 'app_routes.dart';

class AppPages {
  static final pages = [
    GetPage(
      name: AppRoutes.splash,
      page: () => const SplashView(),
      transition: Transition.fade,
    ),
    GetPage(
      name: AppRoutes.onboarding,
      page: () => const OnboardingView(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: AppRoutes.login,
      page: () => const LoginView(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: AppRoutes.register,
      page: () => const RegisterView(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: AppRoutes.home,
      page: () => const HomeView(),
      transition: Transition.fade,
    ),
    GetPage(
      name: AppRoutes.teams,
      page: () => const TeamsView(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: AppRoutes.teamDetail,
      page: () => const TeamDetailView(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: AppRoutes.athleteDetail,
      page: () => const AthleteDetailView(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: AppRoutes.liveStream,
      page: () => const LiveStreamView(),
      transition: Transition.zoom,
    ),
    GetPage(
      name: AppRoutes.betting,
      page: () => const BettingView(),
      transition: Transition.downToUp,
    ),
    GetPage(
      name: AppRoutes.profile,
      page: () => const ProfileView(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: AppRoutes.leaderboard,
      page: () => const LeaderboardView(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: AppRoutes.wallet,
      page: () => const WalletView(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: AppRoutes.settings,
      page: () => const SettingsView(),
      transition: Transition.rightToLeft,
    ),
  ];
}