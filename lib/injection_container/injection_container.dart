import 'package:get_it/get_it.dart';

// Auth
import 'package:zar3a/features/auth/data/data_source/auth_demo_source.dart';
import 'package:zar3a/features/auth/data/repository/auth_repository.dart';

// Location
import 'package:zar3a/features/location/data/data_source/device_location_source.dart';
import 'package:zar3a/features/location/data/repository/location_repository.dart';

// My Plants
import 'package:zar3a/features/my_plants/data/data_source/plants_source.dart';
import 'package:zar3a/features/my_plants/data/repository/plants_repository.dart';

// Onboarding
import 'package:zar3a/features/onboarding/data/data_source/onboarding_local_source.dart';
import 'package:zar3a/features/onboarding/data/repository/onboarding_repository.dart';

// Preferences
import 'package:zar3a/features/preferences/data/data_source/preferences_local_source.dart';
import 'package:zar3a/features/preferences/data/repository/preferences_repository.dart';

final getIt = GetIt.instance;

Future<void> setupDependencies() async {

  // Auth
  getIt.registerLazySingleton<AuthDemoSource>(
    () => AuthDemoSource(),
  );

  getIt.registerLazySingleton<AuthRepository>(
    () => AuthRepository(getIt<AuthDemoSource>()),
  );

  // Location
  getIt.registerLazySingleton<DeviceLocationSource>(
    () => DeviceLocationSource(),
  );

  getIt.registerLazySingleton<LocationRepository>(
    () => LocationRepository(getIt<DeviceLocationSource>()),
  );

  // My Plants
  getIt.registerLazySingleton<PlantsDemoSource>(
    () => PlantsDemoSource(),
  );

  getIt.registerLazySingleton<PlantsRepository>(
    () => PlantsRepository(getIt<PlantsDemoSource>()),
  );

  // Onboarding
  getIt.registerLazySingleton<OnboardingLocalSource>(
    () => OnboardingLocalSource(),
  );

  getIt.registerLazySingleton<OnboardingRepository>(
    () => OnboardingRepository(getIt<OnboardingLocalSource>()),
  );

  // Preferences
  getIt.registerLazySingleton<PreferencesLocalSource>(
    () => PreferencesLocalSource(),
  );

  getIt.registerLazySingleton<PreferencesRepository>(
    () => PreferencesRepository(getIt<PreferencesLocalSource>()),
  );
}