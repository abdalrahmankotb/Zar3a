import 'package:material_ui/material_ui.dart';
import 'package:zar3a/core/theme/app_colors.dart';

class FeatureScaffold extends StatelessWidget {
  const FeatureScaffold({super.key, required this.child});
  final Widget child;
  @override
  Widget build(BuildContext context) => Directionality(
    textDirection: TextDirection.rtl,
    child: Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(padding: const EdgeInsets.all(20), child: child),
        ),
      ),
    ),
  );
}
