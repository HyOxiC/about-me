library;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:provider/provider.dart';

import 'package:about_me/app/app_cubit.dart';
import 'package:about_me/app/app_shell.dart';
import 'package:about_me/core/constants/motion.dart';
import 'package:about_me/core/experiments/analytics_sink.dart';
import 'package:about_me/core/experiments/experiment_service.dart';
import 'package:about_me/core/repositories/catalog_repositories.dart';
import 'package:about_me/core/theme/app_colors.dart';
import 'package:about_me/core/theme/app_theme.dart';
import 'package:about_me/features/splash/presentation/splash_screen.dart';
import 'package:about_me/features/style_quiz/presentation/style_quiz_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
      systemNavigationBarColor: AppColors.backgroundLight,
      systemNavigationBarIconBrightness: Brightness.dark,
    ),
  );
  runApp(const AboutMeApp());
}

class AboutMeApp extends StatelessWidget {
  const AboutMeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider<ProductRepository>(
          create: (_) => const FixtureProductRepository(),
        ),
        RepositoryProvider<FeedRepository>(
          create: (_) => const FixtureFeedRepository(),
        ),
        RepositoryProvider<WishlistRepository>(
          create: (_) => InMemoryWishlistRepository(),
        ),
        RepositoryProvider<PreferencesRepository>(
          create: (_) => InMemoryPreferencesRepository(),
        ),
        RepositoryProvider<AnalyticsSink>(
          create: (_) => DebugConsoleAnalyticsSink(),
        ),
      ],
      child: ChangeNotifierProvider<ExperimentService>(
        create: (_) => ExperimentService(),
        child: BlocProvider(
          create:
              (context) => AppCubit(
                preferencesRepository: context.read<PreferencesRepository>(),
              ),
          child: const _AppView(),
        ),
      ),
    );
  }
}

class _AppView extends StatelessWidget {
  const _AppView();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AppCubit, AppState>(
      builder: (context, state) {
        return MaterialApp(
          title: 'About Me',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light,
          darkTheme: AppTheme.dark,
          themeMode: ThemeMode.light,
          home: AnimatedSwitcher(
            duration: Motion.appSwitch,
            switchInCurve: Motion.standard,
            switchOutCurve: Curves.easeInCubic,
            transitionBuilder: (child, animation) {
              return FadeTransition(opacity: animation, child: child);
            },
            child: switch (state.phase) {
              AppPhase.splash => SplashScreen(
                key: const ValueKey('splash'),
                onComplete: context.read<AppCubit>().splashCompleted,
              ),
              AppPhase.quiz => StyleQuizScreen(
                key: const ValueKey('quiz'),
                onComplete: context.read<AppCubit>().quizCompleted,
              ),
              AppPhase.main => AppShell(
                key: const ValueKey('main'),
                preferences: state.preferences!,
                onResetQuiz: context.read<AppCubit>().resetQuiz,
              ),
            },
          ),
        );
      },
    );
  }
}
