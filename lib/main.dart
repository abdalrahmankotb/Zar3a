import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'package:zar3a/injection_container/injection_container.dart';
import 'package:zar3a/routes/app_router.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await setupDependencies();

  runApp(MyApp());
}
class MyApp extends StatelessWidget {
  MyApp({super.key});

  final GoRouter router = appRouter();

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      routerConfig: router,
    );
  }
}
