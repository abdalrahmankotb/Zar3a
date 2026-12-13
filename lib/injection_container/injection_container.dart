import 'package:get_it/get_it.dart';

// Auth - Data
import 'package:zar3a/features/auth/data/data_source/auth_demo_source.dart';
import 'package:zar3a/features/auth/data/repository/auth_repository.dart';

// Auth - Cubits
import 'package:zar3a/features/auth/view_model/auth_cubit.dart';
import 'package:zar3a/features/auth/view_model/recovery_cubit.dart';
import 'package:zar3a/features/auth/view_model/verification_cubit.dart';

// Chatbot - Data
import 'package:zar3a/features/chatbot/data/data_source/chat_message.dart';
import 'package:zar3a/features/chatbot/data/repository/chat_repository.dart';

// Chatbot - Cubit
import 'package:zar3a/features/chatbot/view_model/chat_cubit.dart';

// Location - Data
import 'package:zar3a/features/location/data/data_source/device_location_source.dart';
import 'package:zar3a/features/location/data/repository/location_repository.dart';
import 'package:zar3a/features/location/data/model/selected_location.dart';

// Location - Cubit
import 'package:zar3a/features/location/view_model/location_cubit.dart';

// My Plants - Data
import 'package:zar3a/features/my_plants/data/data_source/plants_source.dart';
import 'package:zar3a/features/my_plants/data/repository/plants_repository.dart';

// My Plants - Cubit
import 'package:zar3a/features/my_plants/view_model/plants_cubit.dart';

// Onboarding - Data
import 'package:zar3a/features/onboarding/data/data_source/onboarding_local_source.dart';
import 'package:zar3a/features/onboarding/data/repository/onboarding_repository.dart';

// Onboarding - Cubit
import 'package:zar3a/features/onboarding/view_model/onboarding_cubit.dart';

// Preferences - Data
import 'package:zar3a/features/preferences/data/data_source/preferences_local_source.dart';
import 'package:zar3a/features/preferences/data/repository/preferences_repository.dart';

// Preferences - Cubit
import 'package:zar3a/features/preferences/view_model/preferences_cubit.dart';

// Splash - Cubit
import 'package:zar3a/features/splash/view_model/splash_cubit.dart';

final getIt = GetIt.instance;

Future<void> setupDependencies() async {
  // ==========================================
  // DATA SOURCES
  // ==========================================

  // Auth
  getIt.registerLazySingleton<AuthDemoSource>(() => AuthDemoSource());

  // Location
  getIt.registerLazySingleton<DeviceLocationSource>(
    () => DeviceLocationSource(),
  );

  // My Plants
  getIt.registerLazySingleton<PlantsDemoSource>(() => PlantsDemoSource());

  // Onboarding
  getIt.registerLazySingleton<OnboardingLocalSource>(
    () => OnboardingLocalSource(),
  );

  // Preferences
  getIt.registerLazySingleton<PreferencesLocalSource>(
    () => PreferencesLocalSource(),
  );

  // Chatbot
  getIt.registerLazySingleton<ChatbotMockSource>(() => ChatbotMockSource());

  // ==========================================
  // REPOSITORIES
  // ==========================================

  // Auth
  getIt.registerLazySingleton<AuthRepository>(
    () => AuthRepository(getIt<AuthDemoSource>()),
  );

  // Location
  getIt.registerLazySingleton<LocationRepository>(
    () => LocationRepository(getIt<DeviceLocationSource>()),
  );

  // My Plants
  getIt.registerLazySingleton<PlantsRepository>(
    () => PlantsRepository(getIt<PlantsDemoSource>()),
  );

  // Onboarding
  getIt.registerLazySingleton<OnboardingRepository>(
    () => OnboardingRepository(getIt<OnboardingLocalSource>()),
  );

  // Preferences
  getIt.registerLazySingleton<PreferencesRepository>(
    () => PreferencesRepository(getIt<PreferencesLocalSource>()),
  );

  // Chatbot
  getIt.registerLazySingleton<ChatbotRepository>(
    () => ChatbotRepository(getIt<ChatbotMockSource>()),
  );

  // ==========================================
  // CUBITS
  // ==========================================

  // Splash
  getIt.registerFactory<SplashCubit>(() => SplashCubit());

  // Onboarding
  getIt.registerFactory<OnboardingCubit>(
    () => OnboardingCubit(getIt<OnboardingRepository>()),
  );

  // Location
  getIt.registerFactory<LocationCubit>(
    () => LocationCubit(getIt<LocationRepository>()),
  );

  // Preferences
  getIt.registerFactoryParam<PreferencesCubit, IntroLocation?, void>(
    (location, _) =>
        PreferencesCubit(getIt<PreferencesRepository>(), location: location),
  );

  // Auth
  getIt.registerFactory<AuthCubit>(() => AuthCubit(getIt<AuthRepository>()));

  // Recovery
  getIt.registerFactory<RecoveryCubit>(
    () => RecoveryCubit(getIt<AuthRepository>()),
  );

  // Verification
  getIt.registerFactory<VerificationCubit>(() => VerificationCubit());

  // My Plants
  getIt.registerFactory<PlantsCubit>(
    () => PlantsCubit(getIt<PlantsRepository>()),
  );

  // Chatbot
  getIt.registerFactory<ChatbotCubit>(
    () => ChatbotCubit(repository: getIt<ChatbotRepository>(), plantData: {}),
  );
}
