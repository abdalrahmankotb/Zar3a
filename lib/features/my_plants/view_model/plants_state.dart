import '../data/model/plant_model.dart';

enum PlantsFilter { all, indoor, outdoor }

abstract class PlantsState {
  const PlantsState();
}

class PlantsInitial extends PlantsState {
  const PlantsInitial();
}

class PlantsLoading extends PlantsState {
  const PlantsLoading();
}

class PlantsSuccess extends PlantsState {
  const PlantsSuccess({
    required this.allPlants,
    this.filter = PlantsFilter.all,
    this.query = '',
  });

  final List<PlantModel> allPlants;
  final PlantsFilter filter;
  final String query;

  List<PlantModel> get visiblePlants {
    final q = query.trim();
    return allPlants.where((p) {
      final matchesFilter = switch (filter) {
        PlantsFilter.all => true,
        PlantsFilter.indoor => p.placement == PlantPlacement.indoor,
        PlantsFilter.outdoor => p.placement == PlantPlacement.outdoor,
      };
      return matchesFilter && (q.isEmpty || p.name.contains(q));
    }).toList();
  }

  PlantsSuccess copyWith({PlantsFilter? filter, String? query}) => PlantsSuccess(
        allPlants: allPlants,
        filter: filter ?? this.filter,
        query: query ?? this.query,
      );
}

class PlantsFailure extends PlantsState {
  const PlantsFailure(this.message);

  final String message;
}
