import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:zar3a/features/chatbot/view/chat_view.dart';
import 'package:zar3a/features/chatbot/view_model/chat_cubit.dart';
import 'package:zar3a/features/location/data/model/selected_location.dart';
import 'package:zar3a/features/my_plants/data/model/plant_model.dart';

import 'package:zar3a/injection_container/injection_container.dart';
import 'package:zar3a/routes/route_names.dart';

// Splash
import '../features/splash/view/splash_view.dart';
import '../features/splash/view_model/splash_cubit.dart';

// Onboarding
import '../features/onboarding/view/onboarding_view.dart';
import '../features/onboarding/view_model/onboarding_cubit.dart';

// Location
import '../features/location/view/location_view.dart';
import '../features/location/view_model/location_cubit.dart';

// Preferences
import '../features/preferences/view/preferences_view.dart';
import '../features/preferences/view/ready_view.dart';
import '../features/preferences/view_model/preferences_cubit.dart';
import '../features/preferences/data/model/intro_selection.dart';

// Authentication
import '../features/auth/view/auth_view.dart';
import '../features/auth/view/recovery_view.dart';
import '../features/auth/view/verification_view.dart';
import '../features/auth/view_model/auth_cubit.dart';
import '../features/auth/view_model/recovery_cubit.dart';
import '../features/auth/view_model/verification_cubit.dart';
import '../features/auth/data/model/auth_draft.dart';

// My Plants
import '../features/my_plants/view/my_plants_view.dart';
import '../features/my_plants/view_model/plants_cubit.dart';

GoRouter appRouter() {
  return GoRouter(
    initialLocation: RouteNames.chatBot,

    routes: [
      // Splash
      GoRoute(
        path: RouteNames.splash,
        name: RouteNames.splash,
        builder: (context, state) {
          return BlocProvider(
            create: (_) => getIt<SplashCubit>(),
            child: const SplashView(),
          );
        },
      ),

      // Onboarding
      GoRoute(
        path: RouteNames.onboarding,
        name: RouteNames.onboarding,
        builder: (context, state) {
          return BlocProvider(
            create: (_) => getIt<OnboardingCubit>(),
            child: const OnboardingView(),
          );
        },
      ),

      // Location
      GoRoute(
        path: RouteNames.location,
        name: RouteNames.location,
        builder: (context, state) {
          return BlocProvider(
            create: (_) => getIt<LocationCubit>(),
            child: const LocationView(),
          );
        },
      ),

      // Preferences
      GoRoute(
        path: RouteNames.preferences,
        name: RouteNames.preferences,
        builder: (context, state) {
          return BlocProvider(
            create: (_) => getIt<PreferencesCubit>(
              param1: state.extra is IntroLocation
                  ? state.extra as IntroLocation
                  : null,
            ),
            child: const PreferencesView(),
          );
        },
      ),

      // Ready
      GoRoute(
        path: RouteNames.ready,
        name: RouteNames.ready,
        builder: (context, state) {
          return ReadyView(
            selection: state.extra is IntroSelection
                ? state.extra as IntroSelection
                : null,
          );
        },
      ),

      // Login
      GoRoute(
        path: RouteNames.login,
        name: RouteNames.login,
        builder: (context, state) {
          return BlocProvider(
            create: (_) => getIt<AuthCubit>(),
            child: const AuthView(),
          );
        },
      ),

      // Signup
      GoRoute(
        path: RouteNames.signup,
        name: RouteNames.signup,
        builder: (context, state) {
          return BlocProvider(
            create: (_) => getIt<AuthCubit>(),
            child: const AuthView(signup: true),
          );
        },
      ),

      // Recovery
      GoRoute(
        path: RouteNames.recovery,
        name: RouteNames.recovery,
        builder: (context, state) {
          return BlocProvider(
            create: (_) => getIt<RecoveryCubit>(),
            child: const RecoveryView(),
          );
        },
      ),

      // Verification
      GoRoute(
        path: RouteNames.verification,
        name: RouteNames.verification,
        builder: (context, state) {
          return BlocProvider(
            create: (_) => getIt<VerificationCubit>(),
            child: VerificationView(
              draft: state.extra is AuthDraft ? state.extra as AuthDraft : null,
            ),
          );
        },
      ),

      // My Plants
      GoRoute(
        path: RouteNames.myplants,
        name: RouteNames.myplants,
        builder: (context, state) {
          return BlocProvider(
            create: (_) => getIt<PlantsCubit>()..loadPlants(),
            child: const MyPlantsView(),
          );
        },
      ),
      // Chatbot
      GoRoute(
        path: RouteNames.chatBot,
        name: RouteNames.chatBot,
        builder: (context, state) {
          final testPlant = PlantModel(
            id: "555",
            name: "طماطم",
            category: "Vegetable",
            placement: PlantPlacement.indoor,
            lastCare: "2026-12-10",
          );

          return BlocProvider(
            create: (_) => getIt<ChatbotCubit>(),
            child: ChatbotView(plant: testPlant),
          );
        },
      ),
    ],

    errorBuilder: (context, state) {
      return const Scaffold(body: Center(child: Text('Page Not Found')));
    },
  );
}
