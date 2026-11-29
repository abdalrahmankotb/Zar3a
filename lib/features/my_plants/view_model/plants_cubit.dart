import 'package:flutter_bloc/flutter_bloc.dart';

import '../data/repository/plants_repository.dart';
import 'plants_state.dart';

class PlantsCubit extends Cubit<PlantsState> {
  PlantsCubit(this._repository) : super(const PlantsInitial());

  final PlantsRepository _repository;

  Future<void> loadPlants() async {
    emit(const PlantsLoading());
    try {
      final plants = await _repository.getPlants();
      emit(PlantsSuccess(allPlants: plants));
    } catch (_) {
      emit(const PlantsFailure('تعذر تحميل النباتات، حاول مرة أخرى'));
    }
  }

  void setFilter(PlantsFilter filter) {
    final current = state;
    if (current is PlantsSuccess) emit(current.copyWith(filter: filter));
  }

  void search(String query) {
    final current = state;
    if (current is PlantsSuccess) emit(current.copyWith(query: query));
  }
}
