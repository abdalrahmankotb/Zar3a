import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:zar3a/core/theme/app_colors.dart';
import 'package:zar3a/core/theme/app_text_styles.dart';
import 'package:zar3a/core/widgets/app_bottom_nav_widget.dart';
import 'package:zar3a/core/widgets/app_search_field.dart';
import 'package:zar3a/features/my_plants/view/widgets/plant_card_widget.dart';
import 'package:zar3a/features/my_plants/view/widgets/plants_filter_chips_widget.dart';
import 'package:zar3a/features/my_plants/view/widgets/plants_header_widget.dart';
import 'package:zar3a/features/my_plants/view_model/plants_cubit.dart';
import 'package:zar3a/features/my_plants/view_model/plants_state.dart';
import 'package:zar3a/routes/route_names.dart';

class MyPlantsView extends StatelessWidget {
  const MyPlantsView({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<PlantsCubit>();
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: AppColors.background,
        bottomNavigationBar: SafeArea(
          child: AppBottomNavWidget(
            currentIndex: 1,
            onTap: (index) {
              context.go(RouteNames.myplants);
            },
          ),
        ),
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
            child: BlocBuilder<PlantsCubit, PlantsState>(
              builder: (context, state) {
                // الشاشة كلها بتسكرول: الهيدر والبحث والفلاتر والجريد
                return CustomScrollView(
                  slivers: [
                    SliverToBoxAdapter(
                      child: Column(
                        children: [
                          PlantsHeaderWidget(onAddPressed: () {}),
                          const SizedBox(height: 16),
                          AppSearchField(
                            onChanged: cubit.search,
                            hintText: 'ابحث عن نباتك ...',
                          ),
                          const SizedBox(height: 16),
                          PlantsFilterChipsWidget(
                            selected: state is PlantsSuccess
                                ? state.filter
                                : PlantsFilter.all,
                            onSelected: cubit.setFilter,
                            onFilterPressed: () {},
                          ),
                          const SizedBox(height: 16),
                        ],
                      ),
                    ),
                    ..._bodySlivers(state, cubit),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  List<Widget> _bodySlivers(PlantsState state, PlantsCubit cubit) {
    if (state is PlantsLoading || state is PlantsInitial) {
      return const [
        SliverFillRemaining(
          hasScrollBody: false,
          child: Center(
            child: CircularProgressIndicator(color: AppColors.primary),
          ),
        ),
      ];
    }
    if (state is PlantsFailure) {
      return [
        SliverFillRemaining(
          hasScrollBody: false,
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  state.message,
                  style: AppTextStyles.bodyMedium.copyWith(
                    color: AppColors.text,
                  ),
                ),
                TextButton(
                  onPressed: cubit.loadPlants,
                  child: const Text('إعادة المحاولة'),
                ),
              ],
            ),
          ),
        ),
      ];
    }
    final plants = (state as PlantsSuccess).visiblePlants;
    if (plants.isEmpty) {
      return [
        SliverFillRemaining(
          hasScrollBody: false,
          child: Center(
            child: Text(
              'لا توجد نباتات',
              style: AppTextStyles.bodyMedium.copyWith(color: AppColors.text),
            ),
          ),
        ),
      ];
    }
    return [
      SliverGrid.builder(
        itemCount: plants.length,
        gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
          maxCrossAxisExtent: 220,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 0.78,
        ),
        itemBuilder: (_, i) => PlantCardWidget(plant: plants[i]),
      ),
      const SliverToBoxAdapter(child: SizedBox(height: 16)),
    ];
  }
}
